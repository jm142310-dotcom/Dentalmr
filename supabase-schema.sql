-- =====================================================================
-- Esquema para la versión con nube y suscripción (Supabase)
-- Pégalo completo en: Supabase > SQL Editor > New query > Run
-- =====================================================================

-- 1) Datos de cada clínica (una fila por paciente, cita, etc.)
create table if not exists public.docs (
  clinic_id  uuid not null references auth.users(id) on delete cascade,
  path       text not null,                -- ej. patients/abc123, appts/xyz, meta/main
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (clinic_id, path)
);

-- 2) Suscripción de cada clínica
create table if not exists public.subscriptions (
  clinic_id          uuid primary key references auth.users(id) on delete cascade,
  status             text not null default 'trial'
                       check (status in ('trial','active','past_due','canceled')),
  current_period_end timestamptz not null,
  plan               text default 'mensual',
  notes              text,
  updated_at         timestamptz not null default now()
);

alter table public.docs enable row level security;
alter table public.subscriptions enable row level security;

-- 3) ¿La clínica tiene suscripción vigente?
create or replace function public.sub_active(cid uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (
    select 1 from public.subscriptions s
    where s.clinic_id = cid
      and s.status in ('trial','active')
      and s.current_period_end > now()
  );
$$;

-- 4) Reglas de acceso (cada clínica solo ve lo suyo; sin suscripción no puede escribir)
drop policy if exists docs_select on public.docs;
drop policy if exists docs_insert on public.docs;
drop policy if exists docs_update on public.docs;
drop policy if exists docs_delete on public.docs;
create policy docs_select on public.docs for select using (clinic_id = auth.uid());
create policy docs_insert on public.docs for insert with check (clinic_id = auth.uid() and public.sub_active(auth.uid()));
create policy docs_update on public.docs for update using (clinic_id = auth.uid())
                                                    with check (clinic_id = auth.uid() and public.sub_active(auth.uid()));
create policy docs_delete on public.docs for delete using (clinic_id = auth.uid() and public.sub_active(auth.uid()));

-- La clínica solo puede LEER su suscripción. Nadie desde la web puede cambiarla.
drop policy if exists subs_select on public.subscriptions;
create policy subs_select on public.subscriptions for select using (clinic_id = auth.uid());

-- 5) Al crear una cuenta nueva, se le da una prueba gratis (cambia 14 por los días que quieras)
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.subscriptions (clinic_id, status, current_period_end)
  values (new.id, 'trial', now() + interval '14 days');
  return new;
end;
$$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- 6) Sincronización en tiempo real
alter publication supabase_realtime add table public.docs;

-- 7) Fotos y radiografías (almacenamiento privado)
insert into storage.buckets (id, name, public) values ('clinic-files', 'clinic-files', false)
  on conflict (id) do nothing;
drop policy if exists files_select on storage.objects;
drop policy if exists files_insert on storage.objects;
drop policy if exists files_delete on storage.objects;
create policy files_select on storage.objects for select
  using (bucket_id = 'clinic-files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy files_insert on storage.objects for insert
  with check (bucket_id = 'clinic-files' and (storage.foldername(name))[1] = auth.uid()::text and public.sub_active(auth.uid()));
create policy files_delete on storage.objects for delete
  using (bucket_id = 'clinic-files' and (storage.foldername(name))[1] = auth.uid()::text and public.sub_active(auth.uid()));

-- =====================================================================
-- COMANDOS QUE USARÁS TÚ (copia uno, cambia el correo y ejecútalo)
-- =====================================================================

-- Activar o renovar 1 mes a una clínica que ya pagó:
-- update public.subscriptions
--    set status = 'active',
--        current_period_end = greatest(now(), current_period_end) + interval '1 month',
--        updated_at = now()
--  where clinic_id = (select id from auth.users where email = 'correo@clinica.com');

-- Suspender a una clínica que no pagó:
-- update public.subscriptions set status = 'past_due', updated_at = now()
--  where clinic_id = (select id from auth.users where email = 'correo@clinica.com');

-- Ver el estado de todas las clínicas:
-- select u.email, s.status, s.current_period_end
--   from public.subscriptions s join auth.users u on u.id = s.clinic_id
--  order by s.current_period_end;
