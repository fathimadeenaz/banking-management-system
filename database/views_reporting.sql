-- ------------------------------------------------------------
-- 1. Customer Portfolio View
-- Shows customer information, accounts and loans.
-- ------------------------------------------------------------

CREATE OR REPLACE VIEW vw_customer_portfolio AS
SELECT
    c.customer_id,
    c.full_name,
    a.account_id,
    a.account_type,
    a.status AS account_status,
    a.balance,
    l.loan_id,
    l.status AS loan_status,
    l.balance_outstanding
FROM customers c
LEFT JOIN accounts a
    ON a.customer_id = c.customer_id
LEFT JOIN loans l
    ON l.customer_id = c.customer_id;
/



-- ------------------------------------------------------------
-- 2. Daily Transactions View
-- Summarizes transaction count and total amount by date,
-- branch and transaction type.
-- ------------------------------------------------------------

CREATE OR REPLACE VIEW vw_daily_transactions AS
SELECT
    TRUNC(t.txn_ts) AS txn_date,
    a.branch_id,
    t.txn_type,
    COUNT(*) AS txn_count,
    SUM(t.amount) AS total_amount
FROM transactions t
JOIN accounts a
    ON a.account_id = t.account_id
GROUP BY
    TRUNC(t.txn_ts),
    a.branch_id,
    t.txn_type;
/



-- ------------------------------------------------------------
-- 3. Fraud Summary View
-- Summarizes fraud alerts by date, branch, alert code,
-- and severity.
-- ------------------------------------------------------------

CREATE OR REPLACE VIEW vw_fraud_summary AS
SELECT
    TRUNC(f.created_ts) AS alert_date,
    a.branch_id,
    f.alert_code,
    f.severity,
    COUNT(*) AS alert_count
FROM fraud_alerts f
JOIN transactions t
    ON t.txn_id = f.txn_id
JOIN accounts a
    ON a.account_id = t.account_id
GROUP BY
    TRUNC(f.created_ts),
    a.branch_id,
    f.alert_code,
    f.severity;
/