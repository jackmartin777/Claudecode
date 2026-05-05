#!/usr/bin/env bash
# Inject project context when a session starts.
set -euo pipefail

cat <<'CTX'
Project context loaded:
- Branch conventions: feature/*, fix/*, claude/*
- Run `npm test` before declaring tasks complete.
- Hooks log to .claude/logs/tool-use.log
CTX
