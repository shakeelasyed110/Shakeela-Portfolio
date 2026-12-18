#!/bin/sh
# create portfolio website: installs what is needed on first run, then starts every service.
# Usage: sh start.sh      (press Ctrl+C to stop everything)
cd "$(dirname "$0")" || exit 1
PY=python3
command -v python3 >/dev/null 2>&1 || PY=python

command -v "$PY" >/dev/null 2>&1 || { echo "Python 3 is required: https://www.python.org"; exit 1; }
echo "[1/2] Installing dependencies (only the first run takes a while)..."
echo "[2/2] Starting the services (Ctrl+C stops everything)..."
(cd "." && PORT=8080 $PY -m http.server 8080 --bind 0.0.0.0 --directory .) &
wait
