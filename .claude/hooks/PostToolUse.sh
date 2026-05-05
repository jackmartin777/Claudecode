#!/usr/bin/env bash
# Audit log every tool invocation after it completes.
set -euo pipefail

log_dir="${CLAUDE_PROJECT_DIR:-.}/.claude/logs"
mkdir -p "$log_dir"

input="$(cat)"
ts="$(date -u +%FT%TZ)"
tool="$(printf '%s' "$input" | jq -r '.tool_name // "?"')"

printf '%s\t%s\n' "$ts" "$tool" >> "$log_dir/tool-use.log"
