# Sistema dental — versión web

Sistema de gestión para clínicas dentales: pacientes, agenda, odontograma,
cotizaciones, recetas, consentimientos, cobros, gastos, inventario y más.
Funciona dentro del navegador, sin servidor. Cada usuario guarda sus datos
**solo en su propio navegador**.

> **Importante:** este repositorio solo contiene el programa. Los datos de los
> pacientes nunca se suben aquí: viven en el navegador de quien usa la página.

---

## PUBLICARLA EN GITHUB PAGES (sin instalar nada)

### Paso 1. Crea tu cuenta y tu repositorio
1. Entra a https://github.com y crea una cuenta gratis (o inicia sesión).
2. Toca el botón verde **New** (o el signo **+** arriba a la derecha → *New repository*).
3. Escribe un nombre sin espacios ni tildes, por ejemplo: `sistema-dental`.
   **Piensa bien este nombre: forma parte del enlace final y no conviene cambiarlo.**
4. Deja marcado **Public** (en el plan gratuito es lo normal para publicar la página).
5. Toca **Create repository**.

### Paso 2. Sube los archivos
1. En la página del repositorio nuevo toca **uploading an existing file**
   (o **Add file → Upload files**).
2. Arrastra desde esta carpeta: `index.html`, `README.md` y `LICENCIA.txt`
   (y `.nojekyll` si tu computadora te deja verlo; no es obligatorio).
3. **`index.html` debe quedar en la raíz del repositorio** y con ese nombre exacto.
4. Abajo toca **Commit changes**.

### Paso 3. Activa la página
1. En el repositorio ve a **Settings** (arriba) → **Pages** (menú de la izquierda).
2. En **Source** elige **Deploy from a branch**.
3. En **Branch** elige **main** y la carpeta **/ (root)**. Toca **Save**.
4. Espera uno o dos minutos y recarga. Arriba aparecerá el enlace:

   `https://TU-USUARIO.github.io/sistema-dental/`

### Paso 4. Pruébala
1. Abre el enlace en tu teléfono y en tu computadora.
2. Acepta los términos y entra a **Ajustes** para escribir los datos de tu clínica.
3. Crea un paciente de prueba, recarga la página y confirma que sigue ahí.
4. Borra el paciente de prueba.

### Paso 5. Ponla como app en el teléfono
- **iPhone (Safari):** Compartir → *Agregar a pantalla de inicio*.
- **Android (Chrome):** menú de tres puntos → *Agregar a la pantalla principal* / *Instalar app*.
- **Edge en computadora:** menú → Aplicaciones → *Instalar este sitio como una aplicación*.

---

## CÓMO ACTUALIZARLA
1. Haz un **respaldo** en la página (Pacientes → Respaldo de datos → *Descargar respaldo*).
2. En el repositorio toca **Add file → Upload files** y sube el `index.html` nuevo
   **con el mismo nombre**: reemplaza al anterior.
3. Toca **Commit changes**. En un par de minutos la página queda actualizada.
4. Abre la página y confirma que tus pacientes siguen ahí.

Si una actualización falla, entra a `index.html` en GitHub → **History** y
restaura la versión anterior.

---

## ADVERTENCIAS
1. **Los datos están ligados al enlace.** Si cambias el nombre del repositorio, tu
   usuario de GitHub o te mueves a otro servicio (por ejemplo Netlify), el enlace
   cambia y la página aparecerá **vacía**. Haz un respaldo antes de cualquier
   cambio y restáuralo en el enlace nuevo.
2. **Un solo sistema por usuario de GitHub.** Todas las páginas de
   `TU-USUARIO.github.io` comparten el mismo espacio de almacenamiento del
   navegador. Para otra clínica usa otra cuenta de GitHub u otro servicio.
3. **Respaldos:** si borras los datos del navegador o cambias de equipo, pierdes la
   información. Haz un respaldo cada semana y guárdalo en otro lugar.
4. **Repositorio público = el código lo puede ver cualquiera.** Aquí no hay datos de
   pacientes. Pero si le agregas datos tuyos al código (nombre, dirección,
   teléfono, precios), también serían públicos. Usa la pestaña **Ajustes** de la
   página para esos datos: se guardan en tu navegador, no en el repositorio.
5. Los límites gratuitos de GitHub son suficientes para un consultorio. Revísalos
   en su sitio si vas a usarlo con muchas clínicas.

---

## SI PREFIERES USAR GIT (opcional, para quienes ya lo conocen)

```bash
git init
git add .
git commit -m "Primera versión"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/sistema-dental.git
git push -u origin main
```

Luego activa **Settings → Pages** como en el Paso 3.
