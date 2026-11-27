SET SERVEROUTPUT ON;

-- ------------------------------------------------------------
-- 1. Prevent account balances from becoming negative
-- ------------------------------------------------------------

CREATE OR REPLACE TRIGGER trg_accounts_no_negative
BEFORE UPDATE OF balance ON accounts
FOR EACH ROW
BEGIN
    IF :NEW.balance < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'Negative balance not allowed'
        );
    END IF;
END;
/

-- ------------------------------------------------------------
-- 2. Fraud detection trigger
--
-- Rule A: Transactions of $200,000 or more create HIGH alerts.
-- Rule B: More than 5 transactions for the same account within
--         the last minute create a MEDIUM alert.
--
-- A compound trigger avoids querying TRANSACTIONS from its own
-- row-level section, which would cause ORA-04091 (mutating table).
-- ------------------------------------------------------------

CREATE OR REPLACE TRIGGER trg_txn_fraud_flag
FOR INSERT ON transactions
COMPOUND TRIGGER

    v_threshold CONSTANT NUMBER := 200000;

    TYPE t_txn_record IS RECORD (
        txn_id     transactions.txn_id%TYPE,
        account_id transactions.account_id%TYPE
    );

    TYPE t_txn_table IS TABLE OF t_txn_record
        INDEX BY PLS_INTEGER;

    v_inserted_txns t_txn_table;
    v_count PLS_INTEGER := 0;

    AFTER EACH ROW IS
    BEGIN
        -- Rule A: Flag high-value transactions immediately.
        IF :NEW.amount >= v_threshold THEN
            INSERT INTO fraud_alerts (
                alert_id,
                txn_id,
                alert_code,
                severity,
                description
            )
            VALUES (
                seq_alert.NEXTVAL,
                :NEW.txn_id,
                'AMOUNT_THRESHOLD',
                'HIGH',
                'Transaction >= ' || v_threshold || ' ' || :NEW.currency
            );
        END IF;

        -- Save inserted transaction details for the statement-level check.
        v_count := v_count + 1;
        v_inserted_txns(v_count).txn_id := :NEW.txn_id;
        v_inserted_txns(v_count).account_id := :NEW.account_id;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_count_last_min NUMBER;
    BEGIN
        -- Rule B: Check activity after the INSERT statement completes.
        FOR i IN 1 .. v_count LOOP
            SELECT COUNT(*)
            INTO v_count_last_min
            FROM transactions
            WHERE account_id = v_inserted_txns(i).account_id
              AND txn_ts > SYSTIMESTAMP - INTERVAL '1' MINUTE;

            IF v_count_last_min > 5 THEN
                INSERT INTO fraud_alerts (
                    alert_id,
                    txn_id,
                    alert_code,
                    severity,
                    description
                )
                VALUES (
                    seq_alert.NEXTVAL,
                    v_inserted_txns(i).txn_id,
                    'BURST_ACTIVITY',
                    'MEDIUM',
                    'More than 5 transactions in the last minute'
                );
            END IF;
        END LOOP;
    END AFTER STATEMENT;

END trg_txn_fraud_flag;
/