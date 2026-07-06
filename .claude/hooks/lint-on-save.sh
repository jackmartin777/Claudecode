#!/usr/bin/env bash
# Auto-format TypeScript/JavaScript files after Edit or Write.
# Best-effort: failures are logged but do not block.
set -euo pipefail

input="$(cat)"
file="$(printf '%s' "$input" | jq -r '.tool_input.file_path // ""')"

if [ -z "$file" ]; then
  exit 0
fi

case "$file" in
  *.ts|*.tsx|*.js|*.jsx)
    npx eslint --fix "$file" --quiet 2>/dev/null || true
    ;;
esac

exit 0
