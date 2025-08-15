#!/usr/bin/env bash
# Script 2: Buscar un patrón con grep de un txt grande

set -Eeuo pipefail

# 1) Archivo a usar (queda en VARIABLE) 
DEFAULT_FILE="archivolargo.txt"
read -rp "Archivo a usar [${DEFAULT_FILE}]: " entrada
ARCHIVO="${entrada:-$DEFAULT_FILE}"   # <- nombre del archivo en variable

# 2) Patrón a buscar 
read -rp "Patrón (regex) a buscar: " PATRON
[[ -z "$PATRON" ]] && { echo "Patrón vacío. Saliendo."; exit 1; }

# ¿Ignorar mayúsculas/minúsculas? -> -i
read -rp "¿Ignorar mayúsculas/minúsculas? [s/N]: " IRESP
OPTS=(-n -E)                    # -n: nº de línea, -E: regex extendida
[[ "$IRESP" =~ ^[sS]$ ]] && OPTS+=(-i)

echo "=== Buscando en: $ARCHIVO ==="
# Listado de líneas coincidentes
grep "${OPTS[@]}" -- "$PATRON" "$ARCHIVO" || true

# 3) Resumen: total de coincidencias 
if [[ " ${OPTS[*]} " == *" -i "* ]]; then
  TOTAL=$(grep -Eci -- "$PATRON" "$ARCHIVO" || true)
else
  TOTAL=$(grep -Ec  -- "$PATRON" "$ARCHIVO" || true)
fi
echo "Coincidencias encontradas: $TOTAL"
