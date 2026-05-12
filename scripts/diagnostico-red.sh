#!/bin/bash
# diagnostico-red.sh — Reporte de conectividad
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
  ping -c 2 -W 3 "$host" &>/dev/null && echo "  [OK]   $host" || echo "  [FAIL] $host" | tee -a "$REPORTE"
done

echo -e "\n--- 7. PUERTOS LOCALES EN ESCUCHA ---" | tee -a "$REPORTE"
ss -tlnp 2>/dev/null | grep LISTEN | tee -a "$REPORTE"

echo -e "\nReporte guardado en: $REPORTE"
