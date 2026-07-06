---
name: deploy
argument-hint: [environment]
---

Deploy to $ARGUMENTS (default: staging):
1. `npm run build` — confirm clean build
2. `npm test` — all tests green
3. `git status` — no uncommitted changes
4. Push to the remote branch for $ARGUMENTS
5. Report: commit SHA deployed and any build warnings
