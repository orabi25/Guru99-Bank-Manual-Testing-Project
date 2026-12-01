# Test Plan — Guru99 Bank Manual, API & Database Testing

## 1. Introduction
This plan covers the manual testing of Guru99 Bank V4 (https://demo.guru99.com/V4/), a public demo banking application, from the Manager's perspective. The project was executed as a portfolio/CV project to demonstrate ISTQB CTFL-aligned test design, execution and defect reporting across three layers: the web UI, a REST API layer and a database layer.

## 2. Test items
- Guru99 Bank V4 Manager modules: Login/Logout, New Customer, Edit Customer, Delete Customer, New Account, Edit Account, Delete Account, Deposit, Withdrawal, Fund Transfer, Change Password, Balance Enquiry, Mini Statement, Customised Statement.
- ParaBank demo REST API (Parasoft) — used for the API layer because Guru99 Bank exposes no public API; its modules mirror Guru99's (login, customers, accounts, deposit, withdrawal, transfer, statements).
- A local mirror banking database (SQLite) encoding Guru99's business rules — used for the database layer because Guru99's database is not accessible.

## 3. Scope
**In scope:** functional testing of all Manager modules above; field-level validation; CRUD flows; transaction arithmetic (deposit/withdrawal/transfer effects on balances); statement correctness; session/access-control checks; API functional and negative testing; SQL data-integrity and balance-consistency verification.
**Out of scope:** the Customer (non-Manager) role of Guru99 Bank; performance, load and compatibility testing; automation (this is a manual testing project by design); the Password Reset *execution* — Guru99 Bank V4 has no such feature, so those 6 cases are design-only against a generic requirement.

## 4. Requirements under test (traceability)
19 requirements (REQ-LOG-01, REQ-CUS-01…03, REQ-ACC-01…03, REQ-DEP-01/02, REQ-WDR-01/02, REQ-FTR-01…03, REQ-PWD-01, REQ-BAL-01, REQ-MINI-01, REQ-CSTM-01, REQ-PWR-01). Full mapping of requirements ↔ test cases is in the RTM sheet of `Guru99-Bank-Test-Cases.xlsx`. Every requirement is covered by at least one test case.

## 5. Test approach & techniques
- Black-box test design per ISTQB CTFL: **Equivalence Partitioning** (valid/invalid classes per field), **Boundary Value Analysis** (PIN 5/6/7 digits, initial deposit 499/500, address length 255, withdraw amount = balance / balance+1), **Decision Tables** (password-change combinations), **State Transition** (login → logout → Back; account balance chains; delete preconditions), **Error Guessing** (SQL injection, direct-URL access, double-click submit, future dates).
- Test cases follow a fixed template: ID, Title, Requirement link, Priority, Preconditions, Test Data, numbered Steps, one clear Expected Result, Technique. Cases are atomic and independent.
- Peer review: the case set was reviewed with a checklist (clear title, followable steps, single expected result, stated preconditions/data, positive + negative + boundary per requirement, requirement traceability, no duplicates) and with RoboTest AI's Peer Review; findings were triaged by me and the valid ones fixed.
- Execution order respects data dependencies: Login → Customers → Accounts → Transactions → Statements → Change Password → Deletes.
- Defects are filed in Jira as Bug issues with Steps / Expected / Actual, linked to the failing test case.

## 6. Entry & exit criteria
**Entry:** demo credentials generated and login verified; test cases designed and reviewed; Jira project configured.
**Exit:** all executable cases executed; every failure has a bug report; blocked cases documented with reasons; results summarised in the execution report and workbook.

## 7. Test environment & data
- App: https://demo.guru99.com/V4/ with a disposable Manager account generated for this project (valid 20 days from 2026-12-01).
- Test management: Jira (project GB). API: Postman + live verification calls. DB: SQLite.
- Test data is defined per case in the workbook; the execution created Customers 88737/81090/94327/21045 and Accounts 186672/186673/186674.

## 8. Risks & assumptions
- **Shared public demo:** other users and periodic resets can change data; the demo build itself proved unstable during execution (a cluster of HTTP 500 / blank-page defects in the transaction subsystem). Results describe the build as observed on 2026-12-01.
- JavaScript `confirm()` handling differs per browser; delete flows that depend on it may need a re-run in a standard browser (this materialised — see the execution report).
- The ParaBank demo account is shared and resets periodically; API balances cited are as observed at execution time.

## 9. Deliverables
Test plan (this document) · 120 designed test cases in Jira + unified Excel workbook with results · RTM · 29 Jira bug reports + Bug Reports sheet · API test cases & Postman collection · SQL schema, seed and verification results · Execution report · README.
