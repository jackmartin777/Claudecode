---
paths:
  - "src/db/**/*.ts"
  - "src/services/**/*.ts"
  - "**/*.sql"
---

# Database Rules
- All queries go through the service layer, never directly in route handlers.
- Use parameterized queries — never string-concatenate user input into SQL.
- Migrations are append-only; never edit a migration that has already shipped.
- Every new table needs an indexed primary key and explicit foreign key constraints.
- Wrap multi-step writes in a transaction.
