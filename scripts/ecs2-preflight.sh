#!/usr/bin/env bash
set -euo pipefail

echo '== ECS2 ARM preflight =='
date
echo

echo '== OS and architecture =='
uname -a || true
uname -m || true
cat /etc/os-release 2>/dev/null || true
echo

echo '== Memory and disk =='
free -h || true
df -h || true
echo

echo '== Runtime versions =='
for cmd in java python3 mysql psql redis-server node npm; do
  printf '%s: ' "$cmd"
  if command -v "$cmd" >/dev/null 2>&1; then
    "$cmd" --version 2>&1 | head -1 || true
  else
    echo 'not installed'
  fi
done

