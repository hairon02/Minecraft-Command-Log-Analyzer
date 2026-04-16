# Minecraft Log Monitor

Un conjunto de scripts sencillos para monitorear comandos ejecutados por jugadores en un servidor de Minecraft y recibir reportes automáticos por correo electrónico.

## 🚀 Características

- **Análisis Inteligente**: Filtra comandos ejecutados por jugadores (excluyendo `/tp` y ruido del chat).
- **Reportes Diarios**: Genera archivos de texto legibles con la fecha y los comandos encontrados.
- **Notificaciones por Email**: Envía el reporte automáticamente a tu correo electrónico usando SMTP (Gmail).
- **Fácil de Automatizar**: Diseñado para ejecutarse mediante tareas programadas (Cron).

## 📋 Requisitos Previos

El sistema debe tener instalados los siguientes componentes:

- **Bash**: Para ejecutar el script principal de análisis.
- **Perl**: Para el script de envío de correos.
- **Módulos de Perl**:
  - `Net::SMTP::SSL`
  - `Authen::SASL` (requerido para la autenticación de Gmail)

En sistemas basados en Debian/Ubuntu, puedes instalarlos con:
```bash
sudo apt update
sudo apt install libnet-smtp-ssl-perl 
```

## 🛠️ Instalación y Configuración

1. **Clona este repositorio** en tu servidor.
2. **Configura el script de análisis** (`analiza_logs.sh`):
   - Abre el archivo y modifica las variables en la sección `=== CONFIGURACIÓN ===`:
     ```bash
     LOG_DIR="/ruta/a/tus/logs/de/minecraft"
     REPORTE_DIR="/donde/quieras/guardar/los/reportes"
     DESTINO="tu-correo@gmail.com"
     ```
3. **Configura el script de correo** (`enviar_correo.pl`):
   - Modifica las líneas de autenticación con tu correo y **contraseña de aplicación** de Gmail:
     ```perl
     $smtp->auth(
         'tu-correo@gmail.com',
         'tu-contraseña-de-aplicación'
     );
     ```
   - *Nota: Se recomienda usar una "Contraseña de Aplicación" si usas Verificación en Dos Pasos.*
4. **Otorga permisos de ejecución**:
   ```bash
   chmod +x analiza_logs.sh enviar_correo.pl
   ```

## 📈 Uso

Puedes ejecutar el análisis manualmente:
```bash
./analiza_logs.sh
```

### Automatización con Cron

Para recibir un reporte diario (por ejemplo, a las 23:59), añade una entrada al crontab:
```bash
crontab -e
```
Añade la siguiente línea:
```cron
59 23 * * * /ruta/completa/al/proyecto/analiza_logs.sh
```

## ⚠️ Notas de Seguridad

- Este proyecto utiliza un archivo de configuración simple. Asegúrate de que el archivo `enviar_correo.pl` tenga los permisos adecuados para que no sea legible por otros usuarios del sistema si contiene contraseñas.
- ¡No compartas tu contraseña de aplicación en repositorios públicos!

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.
