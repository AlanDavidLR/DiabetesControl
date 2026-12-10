# DiabetesControl

Aplicación móvil **Android** para que una persona con **Diabetes Mellitus tipo 2** lleve un control más preciso de su glucosa, peso, medicamentos y citas médicas.

> Proyecto escolar (Ingeniería en Desarrollo de Software, Universidad México Internacional). Todos los datos de prueba son ficticios.

## Funciones

- Registro e inicio de sesión de pacientes, con recuperación de contraseña por correo.
- Registro de **glucosa** y **peso**, con historial y gráfica de glucosa.
- Control de **medicamentos** con recordatorios (alarmas y notificaciones).
- Registro y consulta de **citas médicas**.
- Foto de perfil (avatar) y pantalla de ajustes.

## Tecnologías

| Parte | Tecnología |
|---|---|
| App móvil | Java, Android (minSdk 21, targetSdk 34), Material Design |
| Servicio web | PHP (carpeta `glucocontrol.php/`) devolviendo JSON |
| Base de datos | MySQL (esquema en `base_de_datos/esquema.sql`) |

## Estado del proyecto

- ✅ **Compila** con JDK 17 y Android SDK 34 (`./gradlew assembleDebug`, verificado en diciembre de 2026).
- ⚠️ **El servidor de pruebas original ya no está en línea**, así que el APK tal cual no puede iniciar sesión. Para probarlo completo hay que levantar tu propio servicio web siguiendo los pasos de abajo (cualquier hosting gratuito con PHP y MySQL sirve).

## Cómo ejecutarlo

1. **Base de datos:** crea una base MySQL e importa `base_de_datos/esquema.sql` (solo estructura, sin datos).
2. **Servicio web:** copia `glucocontrol.php/conexion.example.php` como `conexion.php` y pon tus credenciales. Sube la carpeta a un servidor con PHP.
3. **App:** abre el proyecto en Android Studio y cambia la URL base del servicio web en las clases de la app (actualmente apuntan a un hosting de pruebas).
4. **Correo de recuperación:** en `Recuperacion.java`, sustituye `CAMBIAR_CONTRASENA` y el usuario SMTP por tus credenciales. No las subas al repositorio.

## Seguridad

Las credenciales no se versionan: `conexion.php` está en `.gitignore`. En una versión de producción habría que mover las credenciales SMTP fuera del código de la app y usar contraseñas con hash en el servidor.

## Autor

Alan David López Rojas, ingeniero en desarrollo de software.
