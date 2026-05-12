#!/bin/bash
CONFIG="$(cd "$(dirname "$0")/.." && pwd)/config/app-config.yml"
echo "=== Verificación de configuración app-config.yml ==="
python3 - << PYEOF
import yaml
with open("$CONFIG") as f:
    cfg = yaml.safe_load(f)
    print("Entornos configurados:")
    for env, data in cfg['environments'].items():
        host = data['server']['host']
        port = data['server']['port']
        print(f"  {env:12} → host={host:25} port={port}")
PYEOF
