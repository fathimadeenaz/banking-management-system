-- ------------------------------------------------------------
-- 1. BASIC SELECT QUERIES
-- ------------------------------------------------------------

-- 1.1 Display all customers.
SELECT *
FROM customers
ORDER BY customer_id;

-- 1.2 Display selected customer details.
SELECT
    customer_id,
    full_name,
    email,
    phone
FROM customers
ORDER BY full_name;

-- 1.3 Display all branches.
SELECT
    branch_id,
    branch_name,
    city,
    is_active
FROM branches
ORDER BY city, branch_name;

-- 1.4 Display all accounts.
SELECT
    account_id,
    customer_id,
    branch_id,
    account_type,
    status,
    balance,
    opened_at
FROM accounts
ORDER BY account_id;

-- 1.5 Display all transactions.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    currency,
    txn_ts,
    ref_txn_id,
    notes
FROM transactions
ORDER BY txn_ts DESC, txn_id DESC;

-- ------------------------------------------------------------
-- 2. FILTERING WITH WHERE
-- ------------------------------------------------------------

-- 2.1 Find active accounts.
SELECT
    account_id,
    customer_id,
    account_type,
    balance
FROM accounts
WHERE status = 'ACTIVE'
ORDER BY balance DESC;

-- 2.2 Find active savings accounts.
SELECT
    account_id,
    customer_id,
    balance
FROM accounts
WHERE account_type = 'SAVINGS'
  AND status = 'ACTIVE'
ORDER BY balance DESC;

-- 2.3 Find checking accounts with balances above $1,000.
SELECT
    account_id,
    customer_id,
    balance
FROM accounts
WHERE account_type = 'CHECKING'
  AND balance > 1000
ORDER BY balance DESC;

-- 2.4 Find transactions greater than $500.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    currency,
    txn_ts
FROM transactions
WHERE amount > 500
ORDER BY amount DESC;

-- 2.5 Find high-value transactions using a range.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
WHERE amount BETWEEN 100 AND 1000
ORDER BY amount DESC;

-- 2.6 Find transactions of selected types.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
WHERE txn_type IN ('DEPOSIT', 'WITHDRAW')
ORDER BY txn_ts DESC;

-- ------------------------------------------------------------
-- 3. SORTING WITH ORDER BY
-- ------------------------------------------------------------

-- 3.1 Highest account balances first.
SELECT
    account_id,
    customer_id,
    account_type,
    balance
FROM accounts
ORDER BY balance DESC;

-- 3.2 Lowest transaction amounts first.
SELECT
    txn_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
ORDER BY amount ASC;

-- ------------------------------------------------------------
-- 4. AGGREGATE FUNCTIONS
-- ------------------------------------------------------------

-- 4.1 Count customers.
SELECT COUNT(*) AS total_customers
FROM customers;

-- 4.2 Count accounts.
SELECT COUNT(*) AS total_accounts
FROM accounts;

-- 4.3 Total balances in active accounts.
SELECT ROUND(SUM(balance), 2) AS total_active_account_balances_usd
FROM accounts
WHERE status = 'ACTIVE';

-- 4.4 Average account balance.
SELECT ROUND(AVG(balance), 2) AS average_account_balance_usd
FROM accounts;

-- 4.5 Highest and lowest transaction amounts.
SELECT
    MAX(amount) AS largest_transaction_usd,
    MIN(amount) AS smallest_transaction_usd
FROM transactions;

-- 4.6 Total outstanding loan balances.
SELECT ROUND(SUM(balance_outstanding), 2) AS total_outstanding_loans_usd
FROM loans
WHERE balance_outstanding > 0;

-- ------------------------------------------------------------
-- 5. GROUP BY
-- ------------------------------------------------------------

-- 5.1 Count accounts and calculate balances by account type.
SELECT
    account_type,
    COUNT(*) AS total_accounts,
    ROUND(SUM(balance), 2) AS total_balance_usd,
    ROUND(AVG(balance), 2) AS average_balance_usd
FROM accounts
GROUP BY account_type
ORDER BY total_balance_usd DESC;

-- 5.2 Summarize transactions by transaction type.
SELECT
    txn_type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount_usd,
    ROUND(AVG(amount), 2) AS average_amount_usd
FROM transactions
GROUP BY txn_type
ORDER BY total_amount_usd DESC;

-- 5.3 Count customers by city of their associated branch.
-- A customer with accounts at multiple branches can appear in more than one city.
SELECT
    b.city,
    COUNT(DISTINCT c.customer_id) AS distinct_customers
FROM branches b
JOIN accounts a
    ON a.branch_id = b.branch_id
JOIN customers c
    ON c.customer_id = a.customer_id
GROUP BY b.city
ORDER BY distinct_customers DESC, b.city;

-- ------------------------------------------------------------
-- 6. INNER JOIN QUERIES
-- ------------------------------------------------------------

-- 6.1 Display customers and their accounts.
SELECT
    c.customer_id,
    c.full_name,
    a.account_id,
    a.account_type,
    a.status,
    a.balance
FROM customers c
INNER JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.full_name, a.account_id;

-- 6.2 Display customers, accounts and branch information.
SELECT
    c.customer_id,
    c.full_name,
    a.account_id,
    a.account_type,
    a.balance,
    b.branch_name,
    b.city
FROM customers c
INNER JOIN accounts a
    ON c.customer_id = a.customer_id
INNER JOIN branches b
    ON a.branch_id = b.branch_id
ORDER BY c.full_name, a.account_id;

-- 6.3 Display loans with borrower information.
SELECT
    l.loan_id,
    c.customer_id,
    c.full_name,
    l.principal,
    l.interest_rate,
    l.term_months,
    l.balance_outstanding,
    l.status
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
ORDER BY l.balance_outstanding DESC NULLS LAST;

-- ------------------------------------------------------------
-- 7. LEFT JOIN QUERIES
-- ------------------------------------------------------------

-- 7.1 Display every customer, including customers without accounts.
SELECT
    c.customer_id,
    c.full_name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id, a.account_id;

-- 7.2 Find customers who do not have any accounts.
SELECT
    c.customer_id,
    c.full_name
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
WHERE a.account_id IS NULL
ORDER BY c.customer_id;

-- 7.3 Find customers who do not have any loans.
SELECT
    c.customer_id,
    c.full_name
FROM customers c
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL
ORDER BY c.customer_id;

-- ------------------------------------------------------------
-- 8. BRANCH ANALYSIS
-- ------------------------------------------------------------

-- 8.1 Account count and active account balances by branch.
SELECT
    b.branch_id,
    b.branch_name,
    b.city,
    COUNT(a.account_id) AS total_accounts,
    NVL(ROUND(SUM(CASE WHEN a.status = 'ACTIVE' THEN a.balance ELSE 0 END), 2), 0)
        AS active_account_balances_usd
FROM branches b
LEFT JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY
    b.branch_id,
    b.branch_name,
    b.city
ORDER BY active_account_balances_usd DESC;

-- 8.2 Branches with more than one account.
SELECT
    b.branch_name,
    b.city,
    COUNT(a.account_id) AS total_accounts
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_name, b.city
HAVING COUNT(a.account_id) > 1
ORDER BY total_accounts DESC;

-- 8.3 Branches with more than $10,000 in active account balances.
SELECT
    b.branch_name,
    b.city,
    ROUND(SUM(a.balance), 2) AS active_balances_usd
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
WHERE a.status = 'ACTIVE'
GROUP BY b.branch_name, b.city
HAVING SUM(a.balance) > 10000
ORDER BY active_balances_usd DESC;

-- ------------------------------------------------------------
-- 9. LOAN ANALYSIS
-- ------------------------------------------------------------

-- 9.1 Display loans with an outstanding balance.
SELECT
    l.loan_id,
    c.full_name,
    l.principal,
    l.interest_rate,
    l.term_months,
    l.balance_outstanding,
    l.status
FROM loans l
JOIN customers c
    ON l.customer_id = c.customer_id
WHERE l.balance_outstanding > 0
ORDER BY l.balance_outstanding DESC;

-- 9.2 Summarize loans by status.
SELECT
    status,
    COUNT(*) AS loan_count,
    ROUND(SUM(principal), 2) AS total_original_principal_usd,
    ROUND(SUM(balance_outstanding), 2) AS total_outstanding_usd
FROM loans
GROUP BY status
ORDER BY status;

-- 9.3 Calculate the average outstanding balance for each loan status.
SELECT
    status,
    ROUND(AVG(balance_outstanding), 2) AS average_outstanding_usd
FROM loans
GROUP BY status;

-- ------------------------------------------------------------
-- 10. FRAUD ANALYSIS
-- ------------------------------------------------------------

-- 10.1 Display fraud alerts with transaction and customer details.
SELECT
    f.alert_id,
    f.alert_code,
    f.severity,
    f.description,
    f.created_ts,
    t.txn_id,
    t.txn_type,
    t.amount,
    t.currency,
    a.account_id,
    c.customer_id,
    c.full_name
FROM fraud_alerts f
JOIN transactions t
    ON f.txn_id = t.txn_id
JOIN accounts a
    ON t.account_id = a.account_id
JOIN customers c
    ON a.customer_id = c.customer_id
ORDER BY
    CASE f.severity
        WHEN 'HIGH' THEN 1
        WHEN 'MEDIUM' THEN 2
        WHEN 'LOW' THEN 3
        ELSE 4
    END,
    f.created_ts DESC;

-- 10.2 Count fraud alerts by severity.
SELECT
    severity,
    COUNT(*) AS alert_count
FROM fraud_alerts
GROUP BY severity
ORDER BY alert_count DESC;

-- 10.3 Display high-severity alerts.
SELECT
    alert_id,
    txn_id,
    alert_code,
    severity,
    description,
    created_ts
FROM fraud_alerts
WHERE severity = 'HIGH'
ORDER BY created_ts DESC;

-- ------------------------------------------------------------
-- 11. SUBQUERIES
-- ------------------------------------------------------------

-- 11.1 Find accounts with balances above the average account balance.
SELECT
    account_id,
    customer_id,
    account_type,
    balance
FROM accounts
WHERE balance > (
    SELECT AVG(balance)
    FROM accounts
)
ORDER BY balance DESC;

-- 11.2 Find customers with at least one loan.
SELECT
    customer_id,
    full_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
ORDER BY full_name;

-- 11.3 Find transactions larger than the average transaction amount.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions
)
ORDER BY amount DESC;

-- ------------------------------------------------------------
-- 12. HAVING
-- ------------------------------------------------------------

-- 12.1 Find transaction types with more than five transactions.
SELECT
    txn_type,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY txn_type
HAVING COUNT(*) > 5
ORDER BY transaction_count DESC;

-- 12.2 Find customers whose combined account balances exceed $5,000.
SELECT
    c.customer_id,
    c.full_name,
    ROUND(SUM(a.balance), 2) AS combined_balance_usd
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
WHERE a.status = 'ACTIVE'
GROUP BY c.customer_id, c.full_name
HAVING SUM(a.balance) > 5000
ORDER BY combined_balance_usd DESC;

-- ------------------------------------------------------------
-- 13. DATE AND TIME ANALYSIS
-- ------------------------------------------------------------

-- 13.1 Transactions from the last 30 days.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
WHERE txn_ts >= SYSTIMESTAMP - INTERVAL '30' DAY
ORDER BY txn_ts DESC;

-- 13.2 Group transactions by calendar date.
SELECT
    TRUNC(txn_ts) AS transaction_date,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_amount_usd
FROM transactions
GROUP BY TRUNC(txn_ts)
ORDER BY transaction_date DESC;

-- 13.3 Transactions from the current calendar month.
SELECT
    txn_id,
    account_id,
    txn_type,
    amount,
    txn_ts
FROM transactions
WHERE txn_ts >= TRUNC(SYSDATE, 'MM')
  AND txn_ts < ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1)
ORDER BY txn_ts DESC;

-- ------------------------------------------------------------
-- 14. TRANSACTION ACTIVITY SUMMARY
-- ------------------------------------------------------------

-- 14.1 Summarize deposits and withdrawals separately.
-- This does not calculate net account movement because transfers
-- are separate transaction types and each account is analyzed independently.
SELECT
    txn_type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount_usd,
    ROUND(AVG(amount), 2) AS average_amount_usd
FROM transactions
WHERE txn_type IN ('DEPOSIT', 'WITHDRAW')
GROUP BY txn_type
ORDER BY txn_type;

-- 14.2 Display transaction history for each customer.
SELECT
    c.customer_id,
    c.full_name,
    a.account_id,
    t.txn_id,
    t.txn_type,
    t.amount,
    t.currency,
    t.txn_ts,
    t.notes
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
ORDER BY c.full_name, t.txn_ts DESC;