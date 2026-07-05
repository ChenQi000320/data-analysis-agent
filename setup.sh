#!/usr/bin/env bash
# setup.sh — one-time environment setup: picks a Python 3.10+ interpreter,
# creates .venv, installs requirements.txt.
#
# The `agents` SDK uses `X | None` type-hint syntax evaluated at runtime,
# which Python 3.9 can't parse — hence the version check below.
set -euo pipefail
cd "$(dirname "$0")"

PYTHON_BIN=""
for candidate in python3.13 python3.12 python3.11 python3.10 \
                 /opt/homebrew/bin/python3.13 /opt/homebrew/bin/python3.12 \
                 /opt/homebrew/bin/python3.11 /opt/homebrew/bin/python3.10; do
  if command -v "$candidate" >/dev/null 2>&1; then
    PYTHON_BIN="$(command -v "$candidate")"
    break
  fi
done

if [ -z "$PYTHON_BIN" ]; then
  echo "No Python 3.10+ found. Install one, e.g.:" >&2
  echo "  brew install python@3.11" >&2
  exit 1
fi

echo "Using $("$PYTHON_BIN" --version) at $PYTHON_BIN"

if [ -d .venv ]; then
  echo ".venv already exists — reusing it (delete .venv first to recreate from scratch)."
else
  "$PYTHON_BIN" -m venv .venv
fi

source .venv/bin/activate
pip install --upgrade pip -q
pip install -r requirements.txt -q

echo
echo "Setup complete. Next:"
echo "  source .venv/bin/activate"
echo "  python main.py"
