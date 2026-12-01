# Guru99 Bank - Database (SQL) Test Execution Results

Local mirror database (SQLite): `guru99_bank.db` built from `schema.sql` + `seed.sql`. Guru99 Bank's own database is not publicly accessible, so the DB layer is verified against this mirror, which encodes the same business rules as the UI test cases (unique e-mail, 6-digit PIN, initial deposit >= 500, no negative balance, positive amounts, referential integrity).

**Result: 16/16 SQL verification cases PASSED.**

| ID | Test Case | Requirement | Expected | Actual | Status |
|---|---|---|---|---|---|
| SQL_01 | Stored balance equals the transaction ledger for every account | REQ-DEP-01/REQ-WDR-01 | 0 mismatched accounts (query returns no rows) | OK - 0 row(s): [] | **Pass** |
| SQL_02 | Deposit of 1000 is reflected in Account A's balance | REQ-DEP-01 | Balance = 900 after chain 500 +1000 +100 -500 -200 (deposit included) | OK - 1 row(s): [(900,)] | **Pass** |
| SQL_03 | Fund transfer is atomic: money out of A equals money into B, total conserved | REQ-FTR-01 | out_a = in_b = 200 and total = 500+5000+1000+1000+100-500 = 7100 | OK - 1 row(s): [(200, 200, 7100)] | **Pass** |
| SQL_04 | No account has a negative balance | REQ-WDR-02 | 0 rows | OK - 0 row(s): [] | **Pass** |
| SQL_05 | Duplicate customer e-mail is rejected (UNIQUE) | REQ-CUS-01 | INSERT rejected with a UNIQUE constraint error | Correctly rejected: IntegrityError: UNIQUE constraint failed: customers.email | **Pass** |
| SQL_06 | Account for a nonexistent customer is rejected (FK) | REQ-ACC-01 | INSERT rejected with a FOREIGN KEY constraint error | Correctly rejected: IntegrityError: FOREIGN KEY constraint failed | **Pass** |
| SQL_07 | Deleting a customer who still has accounts is blocked (FK) | REQ-CUS-03 | DELETE rejected with a FOREIGN KEY constraint error; customer remains | Correctly rejected: IntegrityError: FOREIGN KEY constraint failed | **Pass** |
| SQL_08 | Deleting a customer with no accounts succeeds | REQ-CUS-03 | Temp customer inserted | OK - 0 row(s): [] | **Pass** |
| SQL_08b | Delete of the account-less temp customer | REQ-CUS-03 | 1 row deleted, no error | OK - temp customer deleted | **Pass** |
| SQL_09 | Initial deposit below 500 is rejected (CHECK) | REQ-ACC-01 | INSERT rejected with a CHECK constraint error (boundary: 499 < 500) | Correctly rejected: IntegrityError: CHECK constraint failed: initial_deposit >= 500 | **Pass** |
| SQL_10 | Withdrawal larger than the balance is rejected (CHECK balance >= 0) | REQ-WDR-02 | UPDATE rejected with a CHECK constraint error; balance stays 900 | Correctly rejected: IntegrityError: CHECK constraint failed: balance >= 0 | **Pass** |
| SQL_11 | Zero or negative transaction amount is rejected (CHECK amount > 0) | REQ-DEP-02 | INSERT rejected with a CHECK constraint error | Correctly rejected: IntegrityError: CHECK constraint failed: amount > 0 | **Pass** |
| SQL_12 | Mini Statement equivalent: last transactions of Account A, newest first | REQ-MINI-01 | 4 rows (the 4 chain transactions) newest first: Transfer Out 200/900, Withdrawal 500/1100, Deposit 100/1600, Deposit 1000/1500 | OK - 4 row(s): [('Transfer Out', 200, 900), ('Withdrawal', 500, 1100), ('Deposit', 100, 1600), ('Deposit', 1000, 1500)] | **Pass** |
| SQL_13 | Customised Statement equivalent: filter by date and minimum amount | REQ-CSTM-01 | Exactly 1 row: the Deposit of 1000 | OK - 1 row(s): [('Deposit', 1000)] | **Pass** |
| SQL_14 | No orphan transactions (every transaction belongs to an existing account) | REQ-ACC-01 | 0 rows | OK - 0 row(s): [] | **Pass** |
| SQL_15 | All stored PINs are exactly 6 digits | REQ-CUS-01 | 0 rows | OK - 0 row(s): [] | **Pass** |
