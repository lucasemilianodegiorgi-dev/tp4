#!/bin/bash
# Este script lee el YAML y te muestra un resumen
CONFIG="$(cd "$(dirname "$0")/.." && pwd)/config/app-config.yml"
echo "=== Verificación de configuración app-config.yml ==="
python3 -c "import yaml; cfg=yaml.safe_load(open('$CONFIG')); [print(f'Entorno: {k:12} | Host: {v[\"server\"][\"host\"]}') for k,v in cfg['environments'].items()]"
