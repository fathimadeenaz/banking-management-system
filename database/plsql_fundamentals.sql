SET SERVEROUTPUT ON;

PROMPT ============================================================
PROMPT 1. FIRST PL/SQL BLOCK
PROMPT ============================================================

BEGIN
    DBMS_OUTPUT.PUT_LINE('Welcome to the Banking Management System');
END;
/


PROMPT ============================================================
PROMPT 2. VARIABLES AND ASSIGNMENT
PROMPT ============================================================

DECLARE
    v_customer_name VARCHAR2(100);
    v_balance       NUMBER(18,2);
BEGIN
    v_customer_name := 'John Smith';
    v_balance := 2500.75;

    DBMS_OUTPUT.PUT_LINE('Customer: ' || v_customer_name);
    DBMS_OUTPUT.PUT_LINE('Balance: $' || TO_CHAR(v_balance, 'FM999G999G990D00'));
END;
/


PROMPT ============================================================
PROMPT 3. SELECT INTO - READ A REAL ACCOUNT BALANCE
PROMPT ============================================================

DECLARE
    v_account_id NUMBER := 2001;
    v_balance    NUMBER(18,2);
BEGIN
    SELECT balance
      INTO v_balance
      FROM accounts
     WHERE account_id = v_account_id;

    DBMS_OUTPUT.PUT_LINE('Account ID: ' || v_account_id);
    DBMS_OUTPUT.PUT_LINE('Account balance: $' || TO_CHAR(v_balance, 'FM999G999G990D00'));
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Account ' || v_account_id || ' was not found.');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('The account lookup returned more than one row.');
END;
/


PROMPT ============================================================
PROMPT 4. IF / ELSE - CHECK A WITHDRAWAL
PROMPT ============================================================

DECLARE
    v_balance    NUMBER(18,2) := 1500;
    v_withdrawal NUMBER(18,2) := 500;
BEGIN
    IF v_withdrawal <= v_balance THEN
        DBMS_OUTPUT.PUT_LINE('Withdrawal approved');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Insufficient funds');
    END IF;
END;
/

-- Optional practice: change v_withdrawal to 2000 and run this block again.


PROMPT ============================================================
PROMPT 5. FOR LOOP
PROMPT ============================================================

BEGIN
    FOR i IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Transaction number: ' || i);
    END LOOP;
END;
/


PROMPT ============================================================
PROMPT 6. EXCEPTION HANDLING
PROMPT ============================================================

DECLARE
    v_balance NUMBER(18,2);
BEGIN
    SELECT balance
      INTO v_balance
      FROM accounts
     WHERE account_id = -999;

    DBMS_OUTPUT.PUT_LINE('Balance: $' || TO_CHAR(v_balance, 'FM999G999G990D00'));
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Account not found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('More than one account was returned');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/


PROMPT ============================================================
PROMPT 7. BANKING EXERCISE - SIMULATE A WITHDRAWAL DECISION
PROMPT ============================================================

DECLARE
    v_account_id NUMBER := 2002;
    v_withdrawal NUMBER(18,2) := 300;
    v_balance    NUMBER(18,2);
BEGIN
    SELECT balance
      INTO v_balance
      FROM accounts
     WHERE account_id = v_account_id;

    DBMS_OUTPUT.PUT_LINE('Account ID: ' || v_account_id);
    DBMS_OUTPUT.PUT_LINE('Current balance: $' || TO_CHAR(v_balance, 'FM999G999G990D00'));
    DBMS_OUTPUT.PUT_LINE('Withdrawal requested: $' || TO_CHAR(v_withdrawal, 'FM999G999G990D00'));

    IF v_withdrawal <= 0 THEN
        DBMS_OUTPUT.PUT_LINE('Result: Withdrawal amount must be greater than zero');
    ELSIF v_withdrawal <= v_balance THEN
        DBMS_OUTPUT.PUT_LINE('Result: Withdrawal approved');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Result: Insufficient funds');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Account ' || v_account_id || ' does not exist');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Error: The account lookup returned multiple rows');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/
