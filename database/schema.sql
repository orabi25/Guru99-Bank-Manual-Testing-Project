-- Guru99 Bank mirror schema (SQLite) - mirrors the business rules tested in the UI cases
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT NOT NULL,
    gender      TEXT NOT NULL CHECK (gender IN ('male','female')),
    dob         TEXT NOT NULL,
    address     TEXT NOT NULL,
    city        TEXT NOT NULL,
    state       TEXT NOT NULL,
    pin         TEXT NOT NULL CHECK (length(pin) = 6),          -- REQ-CUS-01: PIN must have 6 digits
    mobile      TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE,                            -- REQ-CUS-01: e-mail must be unique
    password    TEXT NOT NULL
);

CREATE TABLE accounts (
    account_no      INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id     INTEGER NOT NULL REFERENCES customers(customer_id),
    account_type    TEXT NOT NULL CHECK (account_type IN ('Savings','Current')),
    initial_deposit INTEGER NOT NULL CHECK (initial_deposit >= 500),  -- REQ-ACC-01: minimum 500
    balance         INTEGER NOT NULL CHECK (balance >= 0)             -- REQ-WDR-02: never overdrawn
);

CREATE TABLE transactions (
    txn_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    account_no    INTEGER NOT NULL REFERENCES accounts(account_no),
    txn_type      TEXT NOT NULL CHECK (txn_type IN ('Deposit','Withdrawal','Transfer Out','Transfer In')),
    amount        INTEGER NOT NULL CHECK (amount > 0),           -- REQ-DEP-02: amount must be positive
    txn_date      TEXT NOT NULL,
    description   TEXT,
    balance_after INTEGER NOT NULL
);
