#!/bin/bash
# =============================================
# Analizador de logs Minecraft - v1.2
# Autor: Eduardo
# Descripción:
#   Analiza el log del servidor Minecraft y genera
#   un reporte con los comandos ejecutados por jugadores,
#   excluyendo /tp y mensajes de chat.
#   Luego envía el reporte por correo.
# =============================================

# === CONFIGURACIÓN ===
LOG_DIR="/home/hairon/Documents/AdminRedes/logMinecraft"          # Ruta a los logs de Minecraft
REPORTE_DIR="/home/hairon/Documents/AdminRedes/logMinecraft"  # Carpeta donde guardar los reportes
DESTINO="example@gmail.com"          # Correo de destino
FECHA=$(date +%F)
LOG="$LOG_DIR/latest.log"
REPORTE="$REPORTE_DIR/reporte_$FECHA.txt"

# Crear carpeta de reportes si no existe
mkdir -p "$REPORTE_DIR"

# === GENERAR REPORTE ===
echo "=== Reporte de comandos ejecutados ($FECHA) ===" > "$REPORTE"

awk '
/Server thread\/INFO\]: \[[A-Za-z0-9_]+: / && $0 !~ /Teleported/ {

    match($0, /\[([A-Za-z0-9_]+): (.*)\]/, arr)

    jugador = arr[1]
    accion = arr[2]

    if (jugador != "" && accion != "")
        print jugador " -> " accion
}
' "$LOG" >> "$REPORTE"

# Si no se encontraron comandos, agregar aviso
if ! grep -q -- "->" "$REPORTE"; then
    echo "No se detectaron comandos (excluyendo /tp) en el log de hoy." >> "$REPORTE"
fi

echo "" >> "$REPORTE"
echo "Archivo analizado: $LOG" >> "$REPORTE"
echo "Fecha del análisis: $(date)" >> "$REPORTE"

# === ENVIAR CORREO CON PERL ===
ASUNTO="Reporte de comandos Minecraft - $FECHA"
PERL_SCRIPT="$REPORTE_DIR/enviar_correo.pl"

if [ ! -x "$PERL_SCRIPT" ]; then
    echo "Error: No se puede ejecutar $PERL_SCRIPT"
    exit 1
fi

perl "$PERL_SCRIPT" "$DESTINO" "$ASUNTO" "$REPORTE"