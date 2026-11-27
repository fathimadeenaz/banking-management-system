-- ============================================================
-- This script is a read-only verification checklist.
-- It does not insert, update, delete, commit, or roll back data.
-- It checks the main objects, sequences, indexes, summary tables,
-- sample data counts and recent audit/fraud records.
-- ============================================================

SET LINESIZE 220;
SET PAGESIZE 100;
SET SERVEROUTPUT ON;

PROMPT
PROMPT ============================================================
PROMPT 1. TABLE VERIFICATION
PROMPT ============================================================

SELECT table_name
FROM user_tables
WHERE table_name IN (
    'BRANCHES',
    'CUSTOMERS',
    'ACCOUNTS',
    'TRANSACTIONS',
    'LOANS',
    'FRAUD_ALERTS',
    'AUDIT_LOG',
    'TXN_DAILY_SUMMARY',
    'LOAN_PORTFOLIO_DAILY'
)
ORDER BY table_name;

PROMPT
PROMPT ============================================================
PROMPT 2. TABLE ROW COUNTS
PROMPT ============================================================

SELECT 'BRANCHES' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL
SELECT 'CUSTOMERS', COUNT(*) FROM customers
UNION ALL
SELECT 'ACCOUNTS', COUNT(*) FROM accounts
UNION ALL
SELECT 'TRANSACTIONS', COUNT(*) FROM transactions
UNION ALL
SELECT 'LOANS', COUNT(*) FROM loans
UNION ALL
SELECT 'FRAUD_ALERTS', COUNT(*) FROM fraud_alerts
UNION ALL
SELECT 'AUDIT_LOG', COUNT(*) FROM audit_log
UNION ALL
SELECT 'TXN_DAILY_SUMMARY', COUNT(*) FROM txn_daily_summary
UNION ALL
SELECT 'LOAN_PORTFOLIO_DAILY', COUNT(*) FROM loan_portfolio_daily
ORDER BY table_name;

PROMPT
PROMPT ============================================================
PROMPT 3. INVALID DATABASE OBJECTS
PROMPT ============================================================

SELECT
    object_name,
    object_type,
    status
FROM user_objects
WHERE status = 'INVALID'
  AND object_type IN (
      'VIEW',
      'PROCEDURE',
      'FUNCTION',
      'PACKAGE',
      'PACKAGE BODY',
      'TRIGGER'
  )
ORDER BY object_type, object_name;

PROMPT No rows above means no invalid objects were found.

PROMPT
PROMPT ============================================================
PROMPT 4. PROJECT OBJECT STATUS
PROMPT ============================================================

SELECT
    object_name,
    object_type,
    status
FROM user_objects
WHERE object_name IN (
    'PKG_UTIL',
    'PKG_BANKING',
    'PR_CHECK_ACCOUNT_BALANCE',
    'FN_GET_ACCOUNT_BALANCE',
    'PR_GET_BALANCE',
    'FN_ACCOUNT_EXISTS',
    'TRG_ACCOUNTS_NO_NEGATIVE',
    'TRG_TXN_FRAUD_FLAG',
    'VW_CUSTOMER_PORTFOLIO',
    'VW_DAILY_TRANSACTIONS',
    'VW_FRAUD_SUMMARY',
    'PR_REFRESH_DAILY_SUMMARIES'
)
ORDER BY object_type, object_name;

PROMPT
PROMPT ============================================================
PROMPT 5. SEQUENCE VERIFICATION
PROMPT ============================================================

SELECT sequence_name, increment_by, last_number, cache_size
FROM user_sequences
WHERE sequence_name IN (
    'SEQ_CUSTOMER',
    'SEQ_ACCOUNT',
    'SEQ_TXN',
    'SEQ_LOAN',
    'SEQ_ALERT',
    'SEQ_AUDIT'
)
ORDER BY sequence_name;

PROMPT
PROMPT ============================================================
PROMPT 6. INDEX VERIFICATION
PROMPT ============================================================

SELECT
    index_name,
    table_name,
    status
FROM user_indexes
WHERE index_name IN (
    'IDX_TXN_ACCOUNT_TS',
    'IDX_ACC_CUSTOMER',
    'IDX_LOAN_CUSTOMER'
)
ORDER BY index_name;

PROMPT
PROMPT ============================================================
PROMPT 7. TRIGGER VERIFICATION
PROMPT ============================================================

SELECT
    trigger_name,
    table_name,
    status
FROM user_triggers
WHERE trigger_name IN (
    'TRG_ACCOUNTS_NO_NEGATIVE',
    'TRG_TXN_FRAUD_FLAG'
)
ORDER BY trigger_name;

PROMPT
PROMPT ============================================================
PROMPT 8. VIEW VERIFICATION
PROMPT ============================================================

SELECT
    view_name
FROM user_views
WHERE view_name IN (
    'VW_CUSTOMER_PORTFOLIO',
    'VW_DAILY_TRANSACTIONS',
    'VW_FRAUD_SUMMARY'
)
ORDER BY view_name;

PROMPT
PROMPT ============================================================
PROMPT 9. SUMMARY TABLE CONTENTS
PROMPT ============================================================

SELECT *
FROM txn_daily_summary
ORDER BY txn_date DESC, branch_id;

SELECT *
FROM loan_portfolio_daily
ORDER BY snapshot_date DESC, branch_id;

PROMPT
PROMPT ============================================================
PROMPT 10. RECENT FRAUD ALERTS
PROMPT ============================================================

SELECT
    alert_id,
    txn_id,
    alert_code,
    severity,
    description,
    created_ts
FROM fraud_alerts
ORDER BY alert_id DESC
FETCH FIRST 10 ROWS ONLY;

PROMPT
PROMPT ============================================================
PROMPT 11. RECENT AUDIT RECORDS
PROMPT ============================================================

SELECT
    audit_id,
    entity_type,
    entity_id,
    action,
    details,
    created_ts
FROM audit_log
ORDER BY audit_id DESC
FETCH FIRST 10 ROWS ONLY;

PROMPT
PROMPT ============================================================
PROMPT 12. ACCOUNT BALANCE SANITY CHECK
PROMPT ============================================================

SELECT
    COUNT(*) AS negative_balance_accounts
FROM accounts
WHERE balance < 0;

PROMPT Expected result: 0

PROMPT
PROMPT ============================================================
PROMPT 13. REFERENTIAL INTEGRITY CHECKS
PROMPT ============================================================

SELECT COUNT(*) AS accounts_without_customers
FROM accounts a
WHERE NOT EXISTS (
    SELECT 1
    FROM customers c
    WHERE c.customer_id = a.customer_id
);

SELECT COUNT(*) AS transactions_without_accounts
FROM transactions t
WHERE NOT EXISTS (
    SELECT 1
    FROM accounts a
    WHERE a.account_id = t.account_id
);

SELECT COUNT(*) AS loans_without_customers
FROM loans l
WHERE NOT EXISTS (
    SELECT 1
    FROM customers c
    WHERE c.customer_id = l.customer_id
);

SELECT COUNT(*) AS alerts_without_transactions
FROM fraud_alerts f
WHERE NOT EXISTS (
    SELECT 1
    FROM transactions t
    WHERE t.txn_id = f.txn_id
);

PROMPT Expected result for each orphan check: 0

PROMPT
PROMPT ============================================================
PROMPT 14. PACKAGE EMI FUNCTION TEST
PROMPT ============================================================

SELECT
    pkg_util.calc_emi(20000, 0.12, 60) AS expected_monthly_emi
FROM dual;

PROMPT Expected result: 444.89