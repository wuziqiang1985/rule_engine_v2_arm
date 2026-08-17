#!/usr/bin/env bash
set -euo pipefail

echo '== ECS2 status placeholder =='
for port in 8761 8777 8762 8703 8701 8702 8710 8711 8712 8080 8081; do
  printf 'port %s: ' "$port"
  if command -v ss >/dev/null 2>&1; then
    ss -ltnp | grep ":$port" || echo 'not listening'
  else
    netstat -lntp 2>/dev/null | grep ":$port" || echo 'not listening'
  fi
done

