---
name: implement
description: Implement an approved plan on the task branch, step by step.
---
- Confirm you are on the task branch, not the default branch.
- Follow the approved plan step by step; if reality differs from the plan, stop and tell me.
- Follow the `clean-code` skill and match the repo's existing conventions (see its CLAUDE.md).
- Commit after each logical step with a clear message.
- Run the linter and existing tests as you go.
- Before reporting done or pushing, run the `reviewer` subagent on the diff and fix blockers.
- When done, summarize what changed vs the plan.
