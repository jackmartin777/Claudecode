---
paths:
  - "src/routes/**/*.ts"
  - "src/api/**/*.ts"
  - "app/api/**/*.ts"
---

# API Rules
- Route handlers parse/validate input and call a service — no business logic inline.
- Validate all external input at the boundary (e.g. with Zod) before it reaches a service.
- Every endpoint that mutates state requires an auth check.
- Return typed error responses; never leak stack traces to the client.
- New endpoints ship with an integration test under `tests/`.
