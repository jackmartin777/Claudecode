#!/usr/bin/env bash
# Block destructive shell calls before they run.
set -euo pipefail

input="$(cat)"
command="$(printf '%s' "$input" | jq -r '.tool_input.command // ""')"

if printf '%s' "$command" | grep -Eq 'rm[[:space:]]+-rf[[:space:]]+/'; then
  echo "Blocked: refusing to run 'rm -rf /' style commands." >&2
  exit 2
fi

exit 0
