#!/usr/bin/env bash
# Script 1: lee datos del usuario: nombre, apellido, etc
# y los guarda en un archivo de texto.

# 1) Pedimos los datos
read -rp "Nombres: " nombres
read -rp "Apellidos: " apellidos
read -rp "Correo electrónico: " correo

# 2) Construir nombre de archivo con la fecha del día en formato (ddMMyyyy)
hoy="$(date +%d%m%Y)"
archivo="Reporte_${hoy}.txt"

# 3) Escribir al archivo con el formato proporcionado
{
  echo "nombres: $nombres"
  echo "apellidos: $apellidos"
  echo "a-mail: $correo"
  echo "generado: $(date '+%Y-%m-%d %H:%M:%S')"
} > "$archivo"

echo "Información guardada en: $archivo"
