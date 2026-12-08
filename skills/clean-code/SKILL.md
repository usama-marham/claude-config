---
name: clean-code
description: Rules for writing clean, self-explanatory code. Use whenever writing, editing, or reviewing any code, in any repo or language.
---
# Clean code

The goal: a person or an agent reading the code for the first time understands it
without asking anyone and without reading comments.

## Naming (most important)
- Every name says what the thing is or does. A reader should know its purpose from the name alone.
- Use full, plain words. No unclear abbreviations, no shorthand, no jargon only you understand.
  - Bad: `amt`, `usrLst`, `procRfnd`, `tmp`, `data2`, `cfg`, `x`
  - Good: `refundAmount`, `activeUsers`, `processPatientRefund`, `pendingRefunds`, `doctorInvoiceConfig`
- Allowed short forms: only universally known ones (`id`, `url`, `api`, `db`, `i` as a plain loop index).
- Variables and constants are nouns: `consultationFee`, `MAX_RETRY_ATTEMPTS`.
- Functions are verb + object: `calculateConsultationFee`, `sendRefundNotification`.
- Booleans read as yes/no questions: `isRefundEligible`, `hasPendingPayment`, `shouldRetry`.
- Collections are plural: `appointments`, `refundRequests`.
- Include the unit when it matters: `timeoutSeconds`, `amountInRupees`, `createdAtUtc`.
- Files and folders are named after what they contain: `patient-refund-service.ts`,
  `doctor_invoice_repository.py`, not `utils2.js`, `helpers.py`, `misc/`.
- Use the business's own terms (consultation, wallet, refund, invoice) consistently. One concept = one name everywhere.
- Follow the repo's existing case style (camelCase, snake_case, etc.).

## Comments
- Don't add comments that repeat what the code says. If code needs a comment to be understood,
  rename or restructure it first.
- Don't leave commented-out code, change logs, or "added by" notes.
- A comment is only allowed to explain **why** something non-obvious is done
  (a business rule, a workaround, an external constraint), never **what** it does.
- Keep docstrings only where the repo's convention requires them (e.g. public APIs).

## Structure
- Small functions that do one thing; the function name describes that one thing.
- Avoid magic numbers and strings: give them named constants.
- Prefer early returns over deep nesting.
- No dead code, unused variables, or unused imports.
- Don't repeat logic; extract it into a well-named function.

## Before finishing
Re-read every name you introduced and ask: "Would someone new to this codebase understand
this name without context?" If not, rename it.
