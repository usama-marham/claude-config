---
name: pr
description: Review and open a pull request for the task branch. Gate 3.
---
1. Run the `reviewer` subagent on the diff; fix blockers and should-fix items.
2. Make sure tests pass.
3. Push the branch (never the default branch). If it is behind the default branch, check with `git merge-tree`; never rebase an already-pushed branch.
4. Open a PR (`gh pr create`) with: problem, business goal, approach, changes,
   test evidence, risks, and screenshots if UI. List any role/permission changes explicitly.
5. Give me the PR link. Do not merge.
