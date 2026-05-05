#!/usr/bin/env bash
# Plugin-bundled guardrail: block force-pushes.
set -euo pipefail

input="$(cat)"
command="$(printf '%s' "$input" | jq -r '.tool_input.command // ""')"

if printf '%s' "$command" | grep -Eq 'git[[:space:]]+push.*--force'; then
  echo "Blocked: force-push is disabled by my-plugin." >&2
  exit 2
fi

exit 0
