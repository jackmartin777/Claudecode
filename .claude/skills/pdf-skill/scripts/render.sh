#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "usage: render.sh <pdf-path> <out-dir>" >&2
  exit 1
fi

mkdir -p "$2"
pdftoppm -png "$1" "$2/page"
