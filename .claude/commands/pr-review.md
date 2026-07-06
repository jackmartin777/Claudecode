---
name: pr-review
argument-hint: [pr-number]
---

Review pull request #$ARGUMENTS:
1. `gh pr view $ARGUMENTS` — read title, description, and linked issues
2. `gh pr diff $ARGUMENTS` — examine every changed file
3. Run the code-reviewer agent on the diff
4. Run the security-auditor agent on the diff
5. Post a consolidated review comment via `gh pr review $ARGUMENTS`
6. Verdict: approve / request-changes / comment
