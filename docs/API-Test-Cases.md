# Guru99 Bank — API Test Cases & Execution Results

**Why ParaBank?** Guru99 Bank V4 has no public API (same situation as SauceDemo in my previous project). The API layer is therefore tested against the **ParaBank demo REST API** (Parasoft, https://parabank.parasoft.com/parabank/services/bank), a practice banking API whose modules mirror Guru99 Bank's: login, customers, accounts, deposit, withdrawal, fund transfer and statements. Demo account `john/demo` (customer 12212) — a shared public demo that resets periodically.

**Executed live on 2026-12-01: 14/16 passed, 2 findings.**

| ID | Test Case (mirrors) | Endpoint | Expected | Actual | Status |
|---|---|---|---|---|---|
| API_01 | Login with valid credentials (TC_LOGIN_01 / REQ-LOG-01) | GET /login/john/demo | 200 + customer profile | 200, customer id 12212, John Smith | Pass |
| API_02 | Login with wrong password (TC_LOGIN_06) | GET /login/john/wrongpass | 400, neutral message | 400 "Invalid username and/or password" | Pass |
| API_03 | Login with nonexistent user (TC_LOGIN_05) | GET /login/nouser/demo | 400, same neutral message | 400 "Invalid username and/or password" | Pass |
| API_04 | Get customer accounts (REQ-BAL-01) | GET /customers/12212/accounts | 200 + account list | 200, 10+ accounts returned | Pass |
| API_05 | Get account details / balance enquiry (TC_BAL_01) | GET /accounts/13566 | 200 + type & balance | 200, SAVINGS, customerId 12212 | Pass |
| API_06 | Get nonexistent account (TC_BAL_03) | GET /accounts/999999999 | 400 | 400 "Could not find account #999999999" | Pass |
| API_07 | Create a new account (TC_ACC_01 / REQ-ACC-01) | POST /createAccount?customerId=12212&newAccountType=1&fromAccountId=13344 | 200 + new account id | 200, new SAVINGS account id 29106 | Pass |
| API_08 | Deposit increases the balance (TC_DEP_01 / REQ-DEP-01) | POST /deposit?accountId=29106&amount=200 | Success message; balance +200 | "Successfully deposited $200"; balance 90.00 → 290.00 | Pass |
| API_09 | Withdraw decreases the balance (TC_WDR_01 / REQ-WDR-01) | POST /withdraw?accountId=29106&amount=50 | Success message; balance −50 | "Successfully withdrew $50"; balance 290.00 → 240.00 | Pass |
| API_10 | Withdraw more than the balance (TC_WDR_03 / REQ-WDR-02) | POST /withdraw?accountId=29106&amount=10000 | Rejected (insufficient funds) | **200 — withdrawal succeeded, balance 215.00 → −9,785.00** | **Fail — Finding F1** |
| API_11 | Transfer moves money between accounts (TC_FT_01 / REQ-FTR-01) | POST /transfer?fromAccountId=29106&toAccountId=13566&amount=25 | Both balances move by exactly 25 | Payer 240.00 → 215.00; payee 125.00 → 150.00 | Pass |
| API_12 | Transfer to a nonexistent account (TC_FT_07) | POST /transfer?...&toAccountId=999999999&amount=10 | 400 | 400 "Could not find account number 29106 and/or 999999999" | Pass |
| API_13 | Get account transactions — mini statement (TC_MINI_01 / REQ-MINI-01) | GET /accounts/29106/transactions | 200 + transaction list | 200, all 6 operations listed (Credit/Debit with amounts & descriptions) | Pass |
| API_14 | Filter transactions by month & type — customised statement (TC_CSTM_01 / REQ-CSTM-01) | GET /accounts/13344/transactions/month/12/type/Debit | Only Debit entries for the month | 200, Debit entries only | Pass |
| API_15 | Get accounts of a nonexistent customer | GET /customers/999999999/accounts | 400 | 400 "Could not find customer #999999999" | Pass |
| API_16 | Deposit a negative amount (TC_DEP_09 / REQ-DEP-02) | POST /deposit?accountId=29106&amount=-50 | Rejected (amount must be positive) | **200 "Successfully deposited $-50"; balance dropped by 50** | **Fail — Finding F2** |

## Findings

- **F1 — The API allows overdrafts (API_10).** Withdrawing 10,000 from an account holding 215 succeeded and drove the balance to −9,785.00. The equivalent Guru99 UI rule (REQ-WDR-02, TC_WDR_03) requires rejection with "Transaction Failed. Account Balance Low!!!". The API enforces no sufficient-funds check.
- **F2 — The API accepts negative deposits (API_16).** Depositing −50 returned success and *reduced* the balance by 50; the transaction was even recorded as a "Credit" of −50.00. No positive-amount validation (REQ-DEP-02).

Both findings are documented in the Postman collection (`postman/ParaBank-API-Collection.json`) as known-finding requests, with the environment in `postman/ParaBank-Environment.json`.
