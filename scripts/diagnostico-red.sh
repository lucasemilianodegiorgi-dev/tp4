#!/bin/bash
# Este script genera un reporte de cómo está la red de tu servidor
set -uo pipefail
FECHA=$(date +"%Y-%m-%d_%H-%M-%S")
REPORTE_DIR="$(cd "$(dirname "$0")/.." && pwd)/reports"
REPORTE="$REPORTE_DIR/red_$FECHA.txt"
HOSTS_TEST="${1:-google.com 8.8.8.8 github.com}"
mkdir -p "$REPORTE_DIR"

echo "--- 1. INTERFACES DE RED ---" | tee -a "$REPORTE"
ip addr show | grep -E "^[0-9]+:|inet " | tee -a "$REPORTE"

echo -e "\n--- 4. CONECTIVIDAD (PING) ---" | tee -a "$REPORTE"
for host in $HOSTS_TEST; do
  if ping -c 2 -W 3 "$host" &>/dev/null; then
    echo "  [OK]   $host — alcanzable" | tee -a "$REPORTE"
  else
    echo "  [FAIL] $host — no responde" | tee -a "$REPORTE"
  fi
done

echo -e "\n--- 7. PUERTOS LOCALES EN ESCUCHA ---" | tee -a "$REPORTE"
ss -tlnp | tee -a "$REPORTE"

echo -e "\nReporte guardado en: $REPORTE"
