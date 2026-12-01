-- Seed: the same scenario executed on the Guru99 Bank UI
INSERT INTO customers (name, gender, dob, address, city, state, pin, mobile, email, password) VALUES
 ('Ahmed Tester','male','1998-01-15','12 Tahrir Street','Cairo','Cairo','123456','01024165769','ahmed.gb.customer1@gmail.com','Test@1234'),  -- Customer A = id 1
 ('Sara Tester','female','1999-05-20','5 Nile Street','Giza','Giza','654321','01112223334','ahmed.gb.customer2@gmail.com','Test@1234');        -- Customer B = id 2

INSERT INTO accounts (customer_id, account_type, initial_deposit, balance) VALUES
 (1,'Savings',500,500),    -- Account A = 1 (TC_ACC_01)
 (1,'Current',5000,5000),  -- Account B = 2 (TC_ACC_02)
 (2,'Savings',1000,1000);  -- Account C = 3 (TC_ACC_11)

-- Transaction chain on Account A (mirrors TC_DEP_01, TC_DEP_07, TC_WDR_01, TC_FT_01)
INSERT INTO transactions (account_no, txn_type, amount, txn_date, description, balance_after) VALUES
 (1,'Deposit',1000,'2026-12-01','Salary',1500),
 (1,'Deposit',100,'2026-12-01','',1600),
 (1,'Withdrawal',500,'2026-12-01','ATM',1100),
 (1,'Transfer Out',200,'2026-12-01','Rent',900),
 (2,'Transfer In',200,'2026-12-01','Rent',5200);
UPDATE accounts SET balance = 900  WHERE account_no = 1;
UPDATE accounts SET balance = 5200 WHERE account_no = 2;
