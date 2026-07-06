# Project Brain

## Commands
npm run lint | npm run build | npm test

## Conventions
- Source code lives in `src/`; tests mirror that structure under `tests/`.
- Files: `kebab-case.ts`. Functions/variables: `camelCase`. Types/classes: `PascalCase`. Constants: `SCREAMING_SNAKE_CASE`.
- No business logic in route handlers — delegate to services.
- Public modules export through an `index` barrel; private helpers stay file-local.
- Every new public function ships with a unit test; bug fixes ship with a regression test.
- Run `npm test` before declaring a task complete.

See `.claude/CLAUDE.md` for the full project constitution.
