# Project Constitution

Always loaded. Always active.

## Architecture rules
- Source code lives in `src/`.
- Tests mirror source structure under `tests/`.
- No business logic in route handlers — delegate to services.
- Public modules export through an `index` barrel; private helpers stay file-local.

## Naming conventions
- Files: `kebab-case.ts`.
- Functions and variables: `camelCase`.
- Types and classes: `PascalCase`.
- Constants: `SCREAMING_SNAKE_CASE`.
- Test files end in `.test.ts` and sit next to the code they cover.

## Test expectations
- Every new public function ships with a unit test.
- Bug fixes ship with a regression test.
- Snapshot tests are reserved for stable serialization formats.
- Run `npm test` before declaring a task complete.

## Repo map
- `src/` — application code.
- `tests/` — integration and end-to-end suites.
- `.claude/skills/` — domain-specific skills loaded on demand.
- `.claude/agents/` — subagent definitions.
- `.claude/hooks/` — deterministic shell hooks.
- `.claude/plugins/` — bundled plugins shipped to the team.
