#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-8765}"

if [[ -f "${ROOT}/.env.local" ]]; then
  set -a
  source "${ROOT}/.env.local"
  set +a
fi

cd "${ROOT}"
exec "${PYTHON_BIN}" server.py --host "${HOST}" --port "${PORT}"
