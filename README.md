# WK LOGÍSTICA
Aplicación web independiente para pedidos y entregas de W&K LOGÍSTICA SL.

## Archivos
- `index.html`: aplicación web.
- `supabase_setup.sql`: tabla, permisos y carga inicial de los 13 registros de la hoja facilitada.
- `vercel.json`: configuración de despliegue.

## Puesta en marcha
1. Crea un proyecto Supabase NUEVO, distinto del proyecto de WK CONTROL.
2. En Supabase > SQL Editor, ejecuta `supabase_setup.sql`.
3. En Supabase > Authentication > Users, crea los usuarios de la empresa (correo y contraseña).
4. En Supabase > Project Settings > API, copia Project URL y Publishable key.
5. En `index.html`, sustituye `PEGA_AQUI_URL_DEL_NUEVO_PROYECTO` y `PEGA_AQUI_PUBLISHABLE_KEY_DEL_NUEVO_PROYECTO` por esos valores. Nunca uses la clave `service_role`.
6. Crea un repositorio GitHub nuevo llamado `wk-logistica` y sube `index.html`, `supabase_setup.sql` y `vercel.json`.
7. En Vercel, importa ESE repositorio nuevo y pulsa Deploy.

## Seguridad
La aplicación exige inicio de sesión. Las políticas RLS permiten leer y gestionar los pedidos solo a usuarios autenticados. Todos los usuarios autenticados comparten la misma lista de pedidos de la empresa. Crea cuentas solo para personal autorizado.

## Datos iniciales
La carga SQL incluye los 13 registros de la tabla aportada. Los campos que estaban vacíos o con `?` quedan sin valor. Los dos días de entrega indicados (04/12/26 y 05/12/26) se han conservado literalmente como fechas ISO 2026-12-04 y 2026-12-05. Comprueba los nombres y poblaciones transcritos antes de usarlo en producción.
