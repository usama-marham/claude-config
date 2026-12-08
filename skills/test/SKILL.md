---
name: test
description: Independent testing of the implemented change using the tester subagent.
---
Delegate to the `tester` subagent. Give it ONLY the acceptance criteria from the task file
and the branch diff, not your implementation reasoning.
Relay its report. If anything FAILS, fix it via /implement and re-run /test.
