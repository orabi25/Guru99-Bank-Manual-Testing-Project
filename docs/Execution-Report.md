# Execution Report — Guru99 Bank

**Run date:** 2026-12-01 · **Application:** Guru99 Bank V4 (https://demo.guru99.com/V4/) · **Test management:** Jira project GB · **Demo Manager:** mngr670271 (see the password note at the end)

## Summary

| Layer | Designed | Executed | Pass | Fail | Blocked |
|---|---|---|---|---|---|
| Web UI | 120 | 114 | 81 | 32 | 1 |
| API (ParaBank) | 16 | 16 | 14 | 2 | 0 |
| Database (SQLite mirror) | 16 | 16 | 16 | 0 | 0 |

- UI pass rate: **71.7%** of decided cases (81 Pass / 32 Fail). The 81 passed cases are **Done** in Jira.
- **31 bug reports** were filed in Jira: **GB-121 – GB-151** (3 Critical, 12 High, 13 Medium, 3 Low by my severity assessment in the workbook's Bug Reports sheet).
- 6 Password Reset cases (GB-94, GB-96, GB-98, GB-100, GB-102, GB-103) are **design-only** — Guru99 Bank V4 has no Forgot/Reset Password feature — and were not executed.
- Per-case actual results are recorded in `Guru99-Bank-Test-Cases.xlsx` (Actual Result + Status columns).

## What failed — the picture

**1. The transaction subsystem is broken in this demo build (the dominant cluster).**
Deposit (GB-137) and Balance Enquiry (GB-138) return HTTP 500 for valid accounts; Edit Account does the same (GB-135, GB-136). Withdrawal and Fund Transfer result pages render without any transaction details (GB-142, GB-143), and Mini Statement / Customised Statement return completely blank pages (GB-144–GB-149). Consequence: no balance or transaction effect could be verified through the UI, and the app never displayed a Transaction ID during the entire run.

**2. Access control.**
The Manager homepage is fully rendered by direct URL while logged out (GB-121), and reappears via the browser Back button after logout (GB-122). (Writes attempted while "logged out" in this state silently fail — the pages render, but the session is not real.)

**3. New Customer validation gaps.**
Blank Address (GB-123), blank State (GB-124) and blank Password (GB-127) are accepted; a future Date of Birth 01/01/2050 is accepted (GB-128); a 7-digit PIN is silently truncated to 6 digits (GB-125); a blank E-mail bypasses validation and wipes the form (GB-126); a 255-character Address first triggers HTTP 500 and is then silently truncated to 50 characters (GB-129).

**4. Edit Customer has no submit validation and a broken confirmation.**
City/Mobile edits persist but the success page is blank (GB-130, GB-131); a 5-digit PIN (GB-132), an invalid e-mail (GB-133) and a City containing numbers (GB-134) are all saved without any check — the same rules the New Customer form enforces are simply absent here.

**5. Smaller items.**
Deposit rejects a blank Description although the case (and the form's own behaviour elsewhere) treats it as optional (GB-139); Deposit amounts of 0 and −500 produce no validation message and end in HTTP 500 (GB-140, GB-141).

**What passed cleanly:** all login negative cases, password masking, SQL-injection resistance (403 from the server, nothing leaked), the full New Customer *client-side* validation set (names, PIN format, mobile, e-mail format, duplicate e-mail incl. case-insensitive), New Account boundaries (499 rejected / 500 accepted), double-click protection on New Account, all Change Password negative cases, and every blank/nonexistent-input rejection in the transaction and statement forms.

## Blocked case (1) — and the delete-case re-run

Eight cases were blocked in the first run. Seven of them (the delete flows) were blocked because the execution browser auto-dismissed JavaScript `confirm()` dialogs as **Cancel**, so the submissions never reached the server — an environment limitation, not an app defect. On 2026-12-01 I re-ran those seven by sending the same requests the forms themselves send, over an authenticated Manager session, and reading the server's own responses:

- **4 Passed:** deleting a nonexistent customer (GB-42) was rejected with "Customer does not exist!!"; deleting customers that still have accounts (GB-40, GB-118) was rejected with "Customer could not be deleted!!. First delete all accounts of this customer then delete the customer"; opening an account for the deleted customer (GB-116) was rejected with "Customer does not exist!!". All four are Done in Jira.
- **3 Failed — 2 new bugs:** Delete Account returns **HTTP 500 and the account is not deleted** (GB-150; cases GB-56, GB-115 — both accounts verified still present afterwards). Delete Customer returned **HTTP 500 with no confirmation**, although the customer was in fact deleted — verified by Edit Customer reporting "Customer does not exist!!" for 21045 (GB-151; case GB-39).

One case remains blocked, and it is not a defect of the case:

| Case | Reason |
|---|---|
| TC_WDR_02 (GB-79) | "Withdraw the full balance" needs the balance; Balance Enquiry is broken (GB-138), so the amount is unknowable. |

## Test data created (still present in the demo)

- **Customer A** 88737 (Ahmed Tester) — City edited to Giza, Mobile to 01112223334 during Edit Customer execution.
- **Customer B** 81090 (female). **Customer C** 94327 (address truncated — GB-129). **Customer T** 21045 (throwaway; deleted during the delete-case re-run).
- Side-effect customers from accepted negative cases: 95716 (blank Address), 42532 (blank State), 16902 (7-digit PIN), 77164 (blank Password), 45247 (future DOB).
- **Accounts:** A 186672 (Savings, opened with 500), B 186673 (Current, 5000), C 186674 (Savings, 1000). Account A's later balance is **unknown** — every channel that could display it is defective (see cluster 1).

## API execution (summary — full detail in `docs/API-Test-Cases.md`)
16 cases against the ParaBank REST API, all endpoints verified live first: **14 Pass, 2 Fail** — the API allows overdrafts (withdrew 10,000 from a 215 balance → −9,785.00) and accepts negative deposits (−50 reduced the balance). Postman collection in `postman/`.

## Database execution (summary — full detail in `database/SQL-Execution-Results.md`)
16 SQL verification cases against a local mirror schema: **16/16 Pass** — ledger/balance consistency, transfer conservation, unique e-mail, FK protection on deletes, CHECK constraints (initial deposit ≥ 500, positive amounts, non-negative balance, 6-digit PIN).

## Password note
Executing TC_PWD_01 changed the demo Manager password, and restoring the original proved impossible: the Change Password form rejects the original password because it contains no digit ("Enter at-least one numeric value"). The current password was handed to the account owner directly and is intentionally not written in this repository. The demo account itself expires around 2026-12-20.
