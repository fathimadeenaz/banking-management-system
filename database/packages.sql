SET SERVEROUTPUT ON;

------------------------------------------------------------------------
-- 1. PKG_UTIL PACKAGE SPECIFICATION
------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE pkg_util AS
    FUNCTION calc_emi(
        principal   NUMBER,
        annual_rate NUMBER,
        term_months NUMBER
    ) RETURN NUMBER;

    PROCEDURE write_audit(
        p_entity_type VARCHAR2,
        p_entity_id   NUMBER,
        p_action      VARCHAR2,
        p_details     VARCHAR2
    );
END pkg_util;
/

------------------------------------------------------------------------
-- 2. PKG_BANKING PACKAGE SPECIFICATION
------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE pkg_banking AS
    PROCEDURE open_account(
        p_customer_id     NUMBER,
        p_branch_id       NUMBER,
        p_account_type    VARCHAR2,
        p_initial_deposit NUMBER,
        o_account_id      OUT NUMBER
    );

    PROCEDURE close_account(p_account_id NUMBER);

    PROCEDURE deposit(
        p_account_id NUMBER,
        p_amount     NUMBER,
        p_notes      VARCHAR2 DEFAULT NULL
    );

    PROCEDURE withdraw(
        p_account_id NUMBER,
        p_amount     NUMBER,
        p_notes      VARCHAR2 DEFAULT NULL
    );

    PROCEDURE transfer(
        p_from_account NUMBER,
        p_to_account   NUMBER,
        p_amount       NUMBER,
        p_notes        VARCHAR2 DEFAULT NULL
    );

    PROCEDURE loan_monthly_payment(
        p_loan_id NUMBER,
        p_amount  NUMBER
    );
END pkg_banking;
/

------------------------------------------------------------------------
-- 3. PKG_UTIL PACKAGE BODY
------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY pkg_util AS

    FUNCTION calc_emi(
        principal   NUMBER,
        annual_rate NUMBER,
        term_months NUMBER
    ) RETURN NUMBER IS
        monthly_rate NUMBER;
        v_power      NUMBER;
        v_emi        NUMBER;
    BEGIN
        IF principal IS NULL OR annual_rate IS NULL OR term_months IS NULL
           OR principal <= 0 OR annual_rate <= 0 OR term_months <= 0 THEN
            RETURN NULL;
        END IF;

        monthly_rate := annual_rate / 12;
        v_power := POWER(1 + monthly_rate, term_months);
        v_emi := principal * monthly_rate * (v_power / (v_power - 1));

        RETURN ROUND(v_emi, 2);
    END calc_emi;


    PROCEDURE write_audit(
        p_entity_type VARCHAR2,
        p_entity_id   NUMBER,
        p_action      VARCHAR2,
        p_details     VARCHAR2
    ) IS
    BEGIN
        INSERT INTO audit_log (
            audit_id,
            entity_type,
            entity_id,
            action,
            details
        ) VALUES (
            seq_audit.NEXTVAL,
            UPPER(p_entity_type),
            p_entity_id,
            UPPER(p_action),
            p_details
        );
    END write_audit;

END pkg_util;
/

------------------------------------------------------------------------
-- 4. PKG_BANKING PACKAGE BODY
------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY pkg_banking AS

    PROCEDURE open_account(
        p_customer_id     NUMBER,
        p_branch_id       NUMBER,
        p_account_type    VARCHAR2,
        p_initial_deposit NUMBER,
        o_account_id      OUT NUMBER
    ) IS
        v_account_type VARCHAR2(20) := UPPER(TRIM(p_account_type));
        v_initial      NUMBER := NVL(p_initial_deposit, 0);
    BEGIN
        IF v_initial < 0 THEN
            RAISE_APPLICATION_ERROR(-20010, 'Initial deposit cannot be negative');
        END IF;

        IF v_account_type NOT IN ('SAVINGS', 'CHECKING') THEN
            RAISE_APPLICATION_ERROR(-20011, 'Account type must be SAVINGS or CHECKING');
        END IF;

        o_account_id := seq_account.NEXTVAL;

        INSERT INTO accounts (
            account_id,
            customer_id,
            branch_id,
            account_type,
            balance
        ) VALUES (
            o_account_id,
            p_customer_id,
            p_branch_id,
            v_account_type,
            0
        );

        IF v_initial > 0 THEN
            deposit(o_account_id, v_initial, 'Initial deposit');
        END IF;

        pkg_util.write_audit(
            'ACCOUNT',
            o_account_id,
            'CREATE',
            'Account opened; initial deposit: ' || TO_CHAR(v_initial)
        );
    END open_account;


    PROCEDURE close_account(p_account_id NUMBER) IS
        v_balance NUMBER;
        v_status  VARCHAR2(20);
    BEGIN
        SELECT balance, status
        INTO v_balance, v_status
        FROM accounts
        WHERE account_id = p_account_id
        FOR UPDATE;

        IF v_status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(-20012, 'Only an active account can be closed');
        END IF;

        IF v_balance <> 0 THEN
            RAISE_APPLICATION_ERROR(-20013, 'Cannot close an account with a non-zero balance');
        END IF;

        UPDATE accounts
        SET status = 'CLOSED',
            closed_at = SYSDATE
        WHERE account_id = p_account_id;

        pkg_util.write_audit('ACCOUNT', p_account_id, 'CLOSE', 'Account closed');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20014, 'Account not found');
    END close_account;


    PROCEDURE deposit(
        p_account_id NUMBER,
        p_amount     NUMBER,
        p_notes      VARCHAR2
    ) IS
        v_status VARCHAR2(20);
        v_txn_id NUMBER;
    BEGIN
        IF p_amount IS NULL OR p_amount <= 0 THEN
            RAISE_APPLICATION_ERROR(-20015, 'Deposit amount must be greater than zero');
        END IF;

        SELECT status
        INTO v_status
        FROM accounts
        WHERE account_id = p_account_id
        FOR UPDATE;

        IF v_status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(-20016, 'Deposits are allowed only on active accounts');
        END IF;

        UPDATE accounts
        SET balance = balance + p_amount
        WHERE account_id = p_account_id;

        v_txn_id := seq_txn.NEXTVAL;

        INSERT INTO transactions (
            txn_id, account_id, txn_type, amount, notes
        ) VALUES (
            v_txn_id, p_account_id, 'DEPOSIT', p_amount, p_notes
        );

        pkg_util.write_audit(
            'TRANSACTION', v_txn_id, 'CREATE',
            'Deposit of ' || TO_CHAR(p_amount) || ' into account ' || TO_CHAR(p_account_id)
        );
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20017, 'Account not found');
    END deposit;


    PROCEDURE withdraw(
        p_account_id NUMBER,
        p_amount     NUMBER,
        p_notes      VARCHAR2
    ) IS
        v_balance NUMBER;
        v_status  VARCHAR2(20);
        v_txn_id  NUMBER;
    BEGIN
        IF p_amount IS NULL OR p_amount <= 0 THEN
            RAISE_APPLICATION_ERROR(-20018, 'Withdrawal amount must be greater than zero');
        END IF;

        SELECT balance, status
        INTO v_balance, v_status
        FROM accounts
        WHERE account_id = p_account_id
        FOR UPDATE;

        IF v_status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(-20019, 'Withdrawals are allowed only on active accounts');
        END IF;

        IF v_balance < p_amount THEN
            RAISE_APPLICATION_ERROR(-20020, 'Insufficient funds');
        END IF;

        UPDATE accounts
        SET balance = balance - p_amount
        WHERE account_id = p_account_id;

        v_txn_id := seq_txn.NEXTVAL;

        INSERT INTO transactions (
            txn_id, account_id, txn_type, amount, notes
        ) VALUES (
            v_txn_id, p_account_id, 'WITHDRAW', p_amount, p_notes
        );

        pkg_util.write_audit(
            'TRANSACTION', v_txn_id, 'CREATE',
            'Withdrawal of ' || TO_CHAR(p_amount) || ' from account ' || TO_CHAR(p_account_id)
        );
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20021, 'Account not found');
    END withdraw;


    PROCEDURE transfer(
        p_from_account NUMBER,
        p_to_account   NUMBER,
        p_amount       NUMBER,
        p_notes        VARCHAR2
    ) IS
        v_from_balance NUMBER;
        v_to_balance   NUMBER;
        v_from_status  VARCHAR2(20);
        v_to_status    VARCHAR2(20);
        v_txn_out      NUMBER;
        v_txn_in       NUMBER;
    BEGIN
        IF p_amount IS NULL OR p_amount <= 0 THEN
            RAISE_APPLICATION_ERROR(-20022, 'Transfer amount must be greater than zero');
        END IF;

        IF p_from_account = p_to_account THEN
            RAISE_APPLICATION_ERROR(-20023, 'Cannot transfer to the same account');
        END IF;

        -- Lock both accounts in ascending ID order to reduce deadlock risk.
        IF p_from_account < p_to_account THEN
            SELECT balance, status
            INTO v_from_balance, v_from_status
            FROM accounts
            WHERE account_id = p_from_account
            FOR UPDATE;

            SELECT balance, status
            INTO v_to_balance, v_to_status
            FROM accounts
            WHERE account_id = p_to_account
            FOR UPDATE;
        ELSE
            SELECT balance, status
            INTO v_to_balance, v_to_status
            FROM accounts
            WHERE account_id = p_to_account
            FOR UPDATE;

            SELECT balance, status
            INTO v_from_balance, v_from_status
            FROM accounts
            WHERE account_id = p_from_account
            FOR UPDATE;
        END IF;

        IF v_from_status <> 'ACTIVE' OR v_to_status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(-20024, 'Both accounts must be active');
        END IF;

        IF v_from_balance < p_amount THEN
            RAISE_APPLICATION_ERROR(-20025, 'Insufficient funds for transfer');
        END IF;

        UPDATE accounts
        SET balance = balance - p_amount
        WHERE account_id = p_from_account;

        UPDATE accounts
        SET balance = balance + p_amount
        WHERE account_id = p_to_account;

        v_txn_out := seq_txn.NEXTVAL;
        v_txn_in  := seq_txn.NEXTVAL;

        INSERT INTO transactions (
            txn_id, account_id, txn_type, amount, ref_txn_id, notes
        ) VALUES (
            v_txn_out, p_from_account, 'TRANSFER_OUT', p_amount, v_txn_in, p_notes
        );

        INSERT INTO transactions (
            txn_id, account_id, txn_type, amount, ref_txn_id, notes
        ) VALUES (
            v_txn_in, p_to_account, 'TRANSFER_IN', p_amount, v_txn_out, p_notes
        );

        pkg_util.write_audit(
            'TRANSACTION', v_txn_out, 'TRANSFER',
            'Transfer of ' || TO_CHAR(p_amount) || ' from account ' ||
            TO_CHAR(p_from_account) || ' to account ' || TO_CHAR(p_to_account)
        );
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20026, 'One or both accounts were not found');
    END transfer;


    PROCEDURE loan_monthly_payment(
        p_loan_id NUMBER,
        p_amount  NUMBER
    ) IS
        v_balance NUMBER;
        v_status  VARCHAR2(20);
    BEGIN
        IF p_amount IS NULL OR p_amount <= 0 THEN
            RAISE_APPLICATION_ERROR(-20027, 'Loan payment must be greater than zero');
        END IF;

        SELECT balance_outstanding, status
        INTO v_balance, v_status
        FROM loans
        WHERE loan_id = p_loan_id
        FOR UPDATE;

        IF v_status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(-20028, 'Loan is not active');
        END IF;

        IF p_amount >= v_balance THEN
            UPDATE loans
            SET balance_outstanding = 0,
                status = 'CLOSED'
            WHERE loan_id = p_loan_id;

            pkg_util.write_audit('LOAN', p_loan_id, 'CLOSE', 'Loan fully repaid');
        ELSE
            UPDATE loans
            SET balance_outstanding = balance_outstanding - p_amount
            WHERE loan_id = p_loan_id;

            pkg_util.write_audit(
                'LOAN', p_loan_id, 'UPDATE',
                'Loan payment of ' || TO_CHAR(p_amount) || ' recorded'
            );
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20029, 'Loan not found');
    END loan_monthly_payment;

END pkg_banking;
/