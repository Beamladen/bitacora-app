# Bitácora de Diseño · Acuario Lomas
## Instrucciones de configuración

Sigue estos pasos EN ORDEN. Toma 15-20 minutos en total.

---

## PASO 1 — Crear cuenta en Supabase (base de datos)

1. Ve a https://supabase.com
2. Clic en "Start your project" → regístrate con cualquier correo
3. Crea un nuevo proyecto:
   - Name: bitacora-acuario
   - Database Password: pon una contraseña segura (guárdala)
   - Region: US East (o el más cercano)
4. Espera ~2 minutos a que termine de crearse

---

## PASO 2 — Crear las tablas en Supabase

1. En tu proyecto de Supabase, clic en "SQL Editor" (menú izquierdo)
2. Clic en "New query"
3. Abre el archivo `SUPABASE_SETUP.sql` de esta carpeta
4. Copia TODO el contenido y pégalo en el editor
5. Clic en "Run" (botón verde)
6. Debe aparecer "Success" sin errores

---

## PASO 3 — Obtener tus claves de Supabase

1. En Supabase, clic en "Settings" (engrane, menú izquierdo)
2. Clic en "API"
3. Copia estos dos valores:
   - **Project URL** (algo como https://xxxx.supabase.co)
   - **anon public** key (cadena larga de letras)

---

## PASO 4 — Pegar las claves en el código

1. Abre el archivo `src/lib/supabase.js`
2. Reemplaza:
   - `PEGA_TU_PROJECT_URL_AQUI` → con tu Project URL
   - `PEGA_TU_ANON_KEY_AQUI`   → con tu anon key
3. Guarda el archivo

---

## PASO 5 — Configurar Supabase para enviar emails de login

1. En Supabase → Authentication → Settings
2. En "Site URL" escribe la URL que te dará Netlify (la obtienes en el Paso 7)
   - Por ahora deja http://localhost:3000 para pruebas locales
3. En "Redirect URLs" agrega también la URL de Netlify cuando la tengas

---

## PASO 6 — Subir a Netlify

1. Ve a https://netlify.com → crea cuenta gratis
2. En el dashboard, arrastra TODA esta carpeta al área que dice
   "Drag and drop your site folder here"
3. Netlify te dará una URL como: https://bitacora-acuario.netlify.app

---

## PASO 7 — Actualizar la URL en Supabase

1. Copia la URL que te dio Netlify
2. Vuelve a Supabase → Authentication → Settings
3. Actualiza "Site URL" con tu URL de Netlify
4. Agrega también en "Redirect URLs"

---

## PASO 8 — ¡Probar!

1. Abre la URL de Netlify en tu navegador
2. Ingresa tu correo: gustavo.carrillo@acuariolomas.com.mx
3. Revisa tu correo → clic en el enlace que llegó
4. Ya estás adentro

---

## Acceso del equipo

- **Gus**: gustavo.carrillo@acuariolomas.com.mx → ve solo sus actividades
- **Carlos**: carlos.acosta@acuariolomas.com.mx → ve solo sus actividades  
- **Jesse**: jrmos@acuariolomas.com.mx → ve todo el equipo + botón Configurar

Los tres entran con "magic link" — reciben un correo con enlace, sin contraseña.

---

## ¿Dudas?

Toma captura de pantalla del paso donde te quedaste y compártela.
