/* Generate unique primary-key values for new records */

CREATE SEQUENCE seq_customer
    START WITH 1031
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;

CREATE SEQUENCE seq_account
    START WITH 2031
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;

CREATE SEQUENCE seq_txn
    START WITH 3031
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;

CREATE SEQUENCE seq_loan
    START WITH 4029
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;

CREATE SEQUENCE seq_alert
    START WITH 5007
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;

CREATE SEQUENCE seq_audit
    START WITH 6001
    INCREMENT BY 1
    NOCYCLE
    CACHE 20;


/* Creating indexes to find matching rows more efficiently. */

-- Helps queries that find transactions for an account
-- and sort/filter those transactions by timestamp.
CREATE INDEX idx_txn_account_ts
    ON transactions (account_id, txn_ts);

-- Helps queries that find accounts belonging to a customer.
CREATE INDEX idx_acc_customer
    ON accounts (customer_id);

-- Helps queries that find loans belonging to a customer.
CREATE INDEX idx_loan_customer
    ON loans (customer_id);