SET SERVEROUTPUT ON;

-- ------------------------------------------------------------
-- 1. Daily transaction summary table
-- One row per calendar date and branch.
-- ------------------------------------------------------------

CREATE TABLE txn_daily_summary (
    txn_date          DATE,
    branch_id         NUMBER,
    deposits_amt      NUMBER(18,2),
    withdrawals_amt   NUMBER(18,2),
    transfers_out_amt NUMBER(18,2),
    transfers_in_amt  NUMBER(18,2),
    CONSTRAINT pk_txn_daily_summary
        PRIMARY KEY (txn_date, branch_id)
);

-- ------------------------------------------------------------
-- 2. Daily loan portfolio summary table
-- One row per snapshot date and branch.
-- ------------------------------------------------------------

CREATE TABLE loan_portfolio_daily (
    snapshot_date    DATE,
    branch_id        NUMBER,
    active_loans     NUMBER,
    closed_loans     NUMBER,
    default_loans    NUMBER,
    outstanding_amt  NUMBER(18,2),
    CONSTRAINT pk_loan_portfolio_daily
        PRIMARY KEY (snapshot_date, branch_id)
);

-- ------------------------------------------------------------
-- 3. ETL procedure
-- Extracts source rows, transforms them into grouped totals,
-- and loads or updates the summary tables using MERGE.
-- ------------------------------------------------------------

CREATE OR REPLACE PROCEDURE pr_refresh_daily_summaries(
    p_date DATE DEFAULT TRUNC(SYSDATE)
)
AS
    v_date DATE := TRUNC(p_date);
BEGIN
    -- STEP 1: Refresh daily transaction totals.
    MERGE INTO txn_daily_summary d
    USING (
        SELECT
            TRUNC(t.txn_ts) AS txn_date,
            a.branch_id,

            SUM(CASE
                WHEN t.txn_type = 'DEPOSIT'
                THEN t.amount ELSE 0
            END) AS deposits_amt,

            SUM(CASE
                WHEN t.txn_type = 'WITHDRAW'
                THEN t.amount ELSE 0
            END) AS withdrawals_amt,

            SUM(CASE
                WHEN t.txn_type = 'TRANSFER_OUT'
                THEN t.amount ELSE 0
            END) AS transfers_out_amt,

            SUM(CASE
                WHEN t.txn_type = 'TRANSFER_IN'
                THEN t.amount ELSE 0
            END) AS transfers_in_amt

        FROM transactions t
        JOIN accounts a
            ON a.account_id = t.account_id
        WHERE t.txn_ts >= v_date
          AND t.txn_ts < v_date + 1
        GROUP BY
            TRUNC(t.txn_ts),
            a.branch_id
    ) s
    ON (
        d.txn_date = s.txn_date
        AND d.branch_id = s.branch_id
    )
    WHEN MATCHED THEN UPDATE SET
        d.deposits_amt      = s.deposits_amt,
        d.withdrawals_amt   = s.withdrawals_amt,
        d.transfers_out_amt = s.transfers_out_amt,
        d.transfers_in_amt  = s.transfers_in_amt
    WHEN NOT MATCHED THEN INSERT (
        txn_date,
        branch_id,
        deposits_amt,
        withdrawals_amt,
        transfers_out_amt,
        transfers_in_amt
    )
    VALUES (
        s.txn_date,
        s.branch_id,
        s.deposits_amt,
        s.withdrawals_amt,
        s.transfers_out_amt,
        s.transfers_in_amt
    );

    -- STEP 2: Refresh daily loan portfolio snapshot.
    MERGE INTO loan_portfolio_daily lpd
    USING (
        WITH customer_branch AS (
            SELECT
                customer_id,
                MIN(branch_id) AS branch_id
            FROM accounts
            GROUP BY customer_id
        )
        SELECT
            v_date AS snapshot_date,
            cb.branch_id,

            SUM(CASE
                WHEN l.status = 'ACTIVE'
                THEN 1 ELSE 0
            END) AS active_loans,

            SUM(CASE
                WHEN l.status = 'CLOSED'
                THEN 1 ELSE 0
            END) AS closed_loans,

            SUM(CASE
                WHEN l.status = 'DEFAULT'
                THEN 1 ELSE 0
            END) AS default_loans,

            SUM(NVL(l.balance_outstanding, 0))
                AS outstanding_amt

        FROM loans l
        JOIN customer_branch cb
            ON cb.customer_id = l.customer_id
        GROUP BY cb.branch_id
    ) s
    ON (
        lpd.snapshot_date = s.snapshot_date
        AND lpd.branch_id = s.branch_id
    )
    WHEN MATCHED THEN UPDATE SET
        lpd.active_loans    = s.active_loans,
        lpd.closed_loans    = s.closed_loans,
        lpd.default_loans   = s.default_loans,
        lpd.outstanding_amt = s.outstanding_amt
    WHEN NOT MATCHED THEN INSERT (
        snapshot_date,
        branch_id,
        active_loans,
        closed_loans,
        default_loans,
        outstanding_amt
    )
    VALUES (
        s.snapshot_date,
        s.branch_id,
        s.active_loans,
        s.closed_loans,
        s.default_loans,
        s.outstanding_amt
    );

END;
/