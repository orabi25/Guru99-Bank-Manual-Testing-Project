-- Guru99 Bank mirror DB - verification queries (run after schema.sql + seed.sql)

-- SQL_01: Stored balance equals the transaction ledger for every account [REQ-DEP-01/REQ-WDR-01]
SELECT a.account_no, a.balance,
              a.initial_deposit + COALESCE(SUM(CASE WHEN t.txn_type IN ('Deposit','Transfer In') THEN t.amount
                                                    WHEN t.txn_type IN ('Withdrawal','Transfer Out') THEN -t.amount END),0) AS ledger_balance
       FROM accounts a LEFT JOIN transactions t ON t.account_no = a.account_no
       GROUP BY a.account_no HAVING a.balance <> ledger_balance;

-- SQL_02: Deposit of 1000 is reflected in Account A's balance [REQ-DEP-01]
SELECT balance FROM accounts WHERE account_no = 1;

-- SQL_03: Fund transfer is atomic: money out of A equals money into B, total conserved [REQ-FTR-01]
SELECT (SELECT SUM(amount) FROM transactions WHERE txn_type='Transfer Out' AND account_no=1) AS out_a,
              (SELECT SUM(amount) FROM transactions WHERE txn_type='Transfer In'  AND account_no=2) AS in_b,
              (SELECT SUM(balance) FROM accounts) AS total_balance;

-- SQL_04: No account has a negative balance [REQ-WDR-02]
SELECT account_no FROM accounts WHERE balance < 0;

-- SQL_05: Duplicate customer e-mail is rejected (UNIQUE) [REQ-CUS-01]
INSERT INTO customers (name, gender, dob, address, city, state, pin, mobile, email, password)
       VALUES ('Copy Cat','male','1990-01-01','1 Street','Cairo','Cairo','111111','01000000000','ahmed.gb.customer1@gmail.com','Test@1234');

-- SQL_06: Account for a nonexistent customer is rejected (FK) [REQ-ACC-01]
INSERT INTO accounts (customer_id, account_type, initial_deposit, balance) VALUES (999999,'Savings',1000,1000);

-- SQL_07: Deleting a customer who still has accounts is blocked (FK) [REQ-CUS-03]
DELETE FROM customers WHERE customer_id = 1;

-- SQL_08: Deleting a customer with no accounts succeeds [REQ-CUS-03]
INSERT INTO customers (name, gender, dob, address, city, state, pin, mobile, email, password)
       VALUES ('Temp User','male','1995-03-03','9 Road','Cairo','Cairo','222222','01222222222','temp.user@gmail.com','Test@1234');

-- SQL_08b: Delete of the account-less temp customer [REQ-CUS-03]
DELETE FROM customers WHERE email = 'temp.user@gmail.com';

-- SQL_09: Initial deposit below 500 is rejected (CHECK) [REQ-ACC-01]
INSERT INTO accounts (customer_id, account_type, initial_deposit, balance) VALUES (1,'Savings',499,499);

-- SQL_10: Withdrawal larger than the balance is rejected (CHECK balance >= 0) [REQ-WDR-02]
UPDATE accounts SET balance = balance - 10000 WHERE account_no = 1;

-- SQL_11: Zero or negative transaction amount is rejected (CHECK amount > 0) [REQ-DEP-02]
INSERT INTO transactions (account_no, txn_type, amount, txn_date, description, balance_after) VALUES (1,'Deposit',0,'2026-12-01','Zero',900);

-- SQL_12: Mini Statement equivalent: last transactions of Account A, newest first [REQ-MINI-01]
SELECT txn_type, amount, balance_after FROM transactions WHERE account_no = 1 ORDER BY txn_id DESC LIMIT 5;

-- SQL_13: Customised Statement equivalent: filter by date and minimum amount [REQ-CSTM-01]
SELECT txn_type, amount FROM transactions WHERE account_no = 1 AND txn_date = '2026-12-01' AND amount >= 1000;

-- SQL_14: No orphan transactions (every transaction belongs to an existing account) [REQ-ACC-01]
SELECT t.txn_id FROM transactions t LEFT JOIN accounts a ON a.account_no = t.account_no WHERE a.account_no IS NULL;

-- SQL_15: All stored PINs are exactly 6 digits [REQ-CUS-01]
SELECT customer_id FROM customers WHERE length(pin) <> 6;
