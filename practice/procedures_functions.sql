SET SERVEROUTPUT ON;

-- ----------------------------------------------------------------------------
-- 1. Procedure: display an account balance
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE pr_check_account_balance (
    p_account_id IN NUMBER
)
AS
    v_balance NUMBER(18,2);
BEGIN
    SELECT balance
      INTO v_balance
      FROM accounts
     WHERE account_id = p_account_id;

    DBMS_OUTPUT.PUT_LINE('Account ID: ' || p_account_id);
    DBMS_OUTPUT.PUT_LINE('Current Balance: $' || TO_CHAR(v_balance, 'FM999999999999990.00'));

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Account not found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('More than one account was returned');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Test procedure
BEGIN
    pr_check_account_balance(2003);
END;
/

-- ----------------------------------------------------------------------------
-- 2. Function: return an account balance
--    Returns NULL when the account does not exist.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_get_account_balance (
    p_account_id IN NUMBER
)
RETURN NUMBER
AS
    v_balance NUMBER(18,2);
BEGIN
    SELECT balance
      INTO v_balance
      FROM accounts
     WHERE account_id = p_account_id;

    RETURN v_balance;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/

-- Test function in a PL/SQL block
DECLARE
    v_result NUMBER(18,2);
BEGIN
    v_result := fn_get_account_balance(2004);

    IF v_result IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE(
            'Account Balance: $' || TO_CHAR(v_result, 'FM999999999999990.00')
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('Account not found');
    END IF;
END;
/

-- Test function in a SQL query
SELECT fn_get_account_balance(-999) AS account_balance
  FROM dual;

-- ----------------------------------------------------------------------------
-- 3. Procedure: return a balance through an OUT parameter
--    Sets the OUT parameter to NULL when the account does not exist.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE pr_get_balance (
    p_account_id IN NUMBER,
    p_balance    OUT NUMBER
)
AS
BEGIN
    SELECT balance
      INTO p_balance
      FROM accounts
     WHERE account_id = p_account_id;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_balance := NULL;
END;
/

-- Test OUT parameter procedure
DECLARE
    v_balance NUMBER(18,2);
BEGIN
    pr_get_balance(2005, v_balance);

    IF v_balance IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE(
            'Balance: $' || TO_CHAR(v_balance, 'FM999999999999990.00')
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('Account not found');
    END IF;
END;
/

-- ----------------------------------------------------------------------------
-- 4. Procedure: function to check whether an account exists
--    Returns 1 when the account exists and 0 when it does not.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_account_exists (
    p_account_id IN NUMBER
)
RETURN NUMBER
AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
      INTO v_count
      FROM accounts
     WHERE account_id = p_account_id;

    IF v_count > 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
/

-- Test challenge function with an existing and a nonexistent ID
BEGIN
    IF fn_account_exists(2006) = 1 THEN
        DBMS_OUTPUT.PUT_LINE('Account 2006 exists');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Account 2006 does not exist');
    END IF;

    IF fn_account_exists(-999) = 1 THEN
        DBMS_OUTPUT.PUT_LINE('Account -999 exists');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Account -999 does not exist');
    END IF;
END;
/

-- ----------------------------------------------------------------------------
-- 5. Verify that the procedures and functions compiled successfully
-- ----------------------------------------------------------------------------
SELECT object_name,
       object_type,
       status
  FROM user_objects
 WHERE object_type IN ('PROCEDURE', 'FUNCTION')
   AND object_name IN (
       'PR_CHECK_ACCOUNT_BALANCE',
       'FN_GET_ACCOUNT_BALANCE',
       'PR_GET_BALANCE',
       'FN_ACCOUNT_EXISTS'
   )
 ORDER BY object_type, object_name;