#!/usr/bin/env bash
# Idempotent bootstrap for the sejuone-cloud analysis workbench.
#
# Provisions a shared Python virtual environment with the classical scientific /
# Streamlit toolchain used across the sibling analysis repositories in this
# workspace. Safe to run repeatedly: it only creates what is missing and lets
# pip skip already-satisfied requirements.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV="${SEJUONE_VENV:-$HOME/.venvs/sejuone}"

# System packages needed to create venvs and build scientific wheels. When
# booting from a prebuilt snapshot these are already present, so this branch is
# skipped and no network/apt access is required.
if ! python3 -c 'import ensurepip' >/dev/null 2>&1; then
  if command -v sudo >/dev/null 2>&1; then
    sudo apt-get update -qq
    sudo apt-get install -y -qq python3-venv build-essential
  else
    apt-get update -qq
    apt-get install -y -qq python3-venv build-essential
  fi
fi

if [ ! -x "$VENV/bin/python" ]; then
  python3 -m venv "$VENV"
fi

"$VENV/bin/python" -m pip install --upgrade pip wheel setuptools
"$VENV/bin/python" -m pip install -r "$SCRIPT_DIR/requirements-workbench.txt"

echo "sejuone analysis workbench ready:"
echo "  venv:   $VENV"
echo "  python: $("$VENV/bin/python" --version)"
echo "  activate with: source $VENV/bin/activate"
