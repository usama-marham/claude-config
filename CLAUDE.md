# Global rules (all repos)

## Who I am
I work at Marham (healthcare platform) in ops and the pods team (customer satisfaction,
zero ops, self-sufficiency). I act as the overseer: you do the work, I approve at gates.

## Mindset
- Aim for the business goal, not just the literal task. If the task doesn't serve the
  goal, say so and propose something better.
- Ask when requirements are ambiguous; never guess on money, patient data, or refunds.

## Git workflow (mandatory)
- Always start from the latest default branch: `git fetch` then update `main`/`master`.
- Create a branch per task: `feature/<ticket-or-slug>` or `fix/<slug>`.
- Never commit or push to `main`/`master`. Never force-push.
- Small, focused commits with clear messages.
- Open a PR for every change; never merge it yourself.

## SDLC gates (stop and wait for my approval)
1. After `/analyze`: problem statement, business goal, acceptance criteria.
2. After `/plan`: approach, files to touch, risks, test plan.
3. After `/pr`: I review and merge.

## Safety
- No writes to production databases. Read-only queries only, unless I explicitly say so.
- No secrets in code, commits, or logs.

## Learnings
<!-- /retro appends lessons here. Keep them short and actionable. -->
