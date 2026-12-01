# Guru99 Bank — Manual, API & Database Testing Project

A complete manual testing project I planned, designed and executed against **Guru99 Bank V4** (https://demo.guru99.com/V4/), covering the Manager-side banking modules end to end: Login, Customers, Accounts, Transactions, Statements and Change Password — plus an API layer and a database layer.

**Test management:** Jira project **GB** ("Guru99 Bank") — 120 test cases (GB-1–GB-120) and 31 bug reports (GB-121–GB-151).
**Design techniques (ISTQB CTFL):** Equivalence Partitioning, Boundary Value Analysis, Decision Tables, State Transition Testing and Error Guessing. Every test case traces to a requirement (19 requirements, REQ-LOG-01 … REQ-PWR-01) — see the RTM sheet in the workbook.

## Results at a glance

| Layer | Designed | Executed | Pass | Fail | Blocked | Notes |
|---|---|---|---|---|---|---|
| Web UI (Jira GB) | 120 | 114 | 81 | 32 | 1 | 6 Password Reset cases are design-only (see below) |
| API (ParaBank) | 16 | 16 | 14 | 2 | – | 2 findings: overdraft allowed, negative deposit accepted |
| Database (SQLite mirror) | 16 | 16 | 16 | 0 | – | Balance/ledger consistency and integrity rules verified |

UI pass rate: **71.7%** of decided cases (81 of 113). All 81 passed cases are Done in Jira; every failure has a bug report (GB-121–GB-151).

## Most important findings

1. **The transaction subsystem is largely broken in the current demo build.** Deposit and Balance Enquiry return **HTTP 500** for valid accounts, Edit Account and Delete Account do the same (a delete account request never deletes anything), Withdrawal/Fund Transfer result pages show no details, and Mini/Customised Statements return **completely blank pages**. Because every balance channel is broken, transaction effects could not be verified end-to-end (documented honestly in the affected cases).
2. **Access control defect (GB-121):** the Manager homepage is fully rendered by direct URL **without logging in**, and reappears with the browser Back button after logout (GB-122).
3. **Validation gaps:** blank Address, blank State and blank Password are accepted on New Customer; a future Date of Birth (01/01/2050) is accepted; a 7-digit PIN is silently truncated to 6 digits; a 255-character Address is silently truncated to 50 characters; and the Edit Customer form applies changes with **no validation at all** (5-digit PIN, invalid e-mail, City with numbers all saved).
4. **API findings (ParaBank):** withdrawing more than the balance succeeded and drove the account to −9,785.00, and a deposit of −50 was accepted and *reduced* the balance — the API enforces neither sufficient funds nor positive amounts.

## Scope notes (being transparent)

- **Password Reset (6 cases) is design-only.** Guru99 Bank V4 has no Forgot/Reset Password feature (verified on the login page), so those cases document the expected behaviour for a generic banking requirement (REQ-PWR-01) and were not executed.
- **1 UI case is Blocked, not failed.** Seven delete cases were initially blocked because the execution browser auto-dismissed JavaScript `confirm()` dialogs as Cancel; I later re-ran them by sending the forms' own requests directly to the server — 4 passed and 3 failed with 2 new bugs (GB-150, GB-151). The one remaining blocked case (withdraw the full balance) needs a readable balance, which defect GB-138 makes impossible. Each case states its outcome in the workbook.
- **API layer:** Guru99 Bank has no public API, so — as in my SauceDemo project — the API work runs against a practice banking API with the same modules (ParaBank, Parasoft). Every endpoint was verified live before use.
- **Database layer:** Guru99's own database is not accessible, so I built a local mirror schema (SQLite) encoding the same business rules and verified it with 16 executed SQL cases.
- The demo **Manager password changed during execution** (test case TC_PWD_01) and could not be restored, because the Change Password form rejects the original password for containing no digit. Noted here so nobody wastes time on the old credentials.

## How the test cases were built

I authored the cases module by module in Jira using the ISTQB techniques above, then used **RoboTest AI** two ways: its generator produced 55 additional cases, and its Peer Review scored my first 58 cases 58/100. I cross-checked everything myself — most of RoboTest's cases duplicated mine or used invented data, but I merged 17 genuinely new cases from it (security checks such as SQL injection and direct-URL access, zero/negative deposits, future DOB, double-click submit…) and applied 2 review fixes (split a non-atomic case; strengthened a read-only-fields assertion). A duplicate audit over the final 120 cases found no duplicates.

## Repository contents

- `Guru99-Bank-Test-Cases.xlsx` — the unified workbook: **Total Test Cases** (all 120 with preconditions, test data, steps, expected/actual results and status), **Test Summary**, **RTM** (requirement ↔ test case traceability), **Bug Reports** (the 31 Jira bugs with severity).
- `docs/Test-Plan.md` — the test plan.
- `docs/Execution-Report.md` — what was executed, what happened, and the blocked-case analysis.
- `docs/API-Test-Cases.md` — the 16 API cases with live execution evidence and the 2 findings.
- `postman/` — Postman collection + environment for the ParaBank API (import and run).
- `database/` — mirror DB: `schema.sql`, `seed.sql`, `verification_queries.sql`, `SQL-Execution-Results.md` (16/16 passed).
- `robotest/` — the raw RoboTest AI generation export that fed the merge (kept for transparency).

## Tools

Jira (test management & defect tracking) · Postman · SQLite · Excel · RoboTest AI (generation + peer review, human-verified) · ISTQB CTFL fundamentals.
