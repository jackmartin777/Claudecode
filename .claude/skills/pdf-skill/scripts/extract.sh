#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "usage: extract.sh <pdf-path>" >&2
  exit 1
fi

pdftotext -layout "$1" -
