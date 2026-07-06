#!/usr/bin/env bash
# Before git commit: type check → lint → test.
# Only runs when the Bash command contains "git commit".
# Each check is skipped if the required config file is absent.
# Exit 2 blocks the action; exit 0 allows it.
set -euo pipefail

input="$(cat)"
command="$(printf '%s' "$input" | jq -r '.tool_input.command // ""')"

if ! printf '%s' "$command" | grep -q 'git commit'; then
  exit 0
fi

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || echo .)"

if [ -f "$repo_root/tsconfig.json" ]; then
  npx tsc --noEmit || exit 2
fi

staged_ts="$(git diff --cached --name-only | grep -E '\.(ts|tsx)$' || true)"
if [ -n "$staged_ts" ] && [ -f "$repo_root/.eslintrc.json" -o -f "$repo_root/.eslintrc.js" -o -f "$repo_root/eslint.config.js" ]; then
  printf '%s\n' "$staged_ts" | xargs npx eslint --quiet || exit 2
fi

if [ -f "$repo_root/package.json" ] && node -e "require('./package.json').scripts.test" &>/dev/null 2>&1; then
  npm test -- --silent || exit 2
fi

echo "All checks passed!"
exit 0
