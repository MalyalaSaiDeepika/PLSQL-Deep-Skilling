CREATE OR REPLACE PACKAGE BODY AccountOperations AS

    PROCEDURE OpenAccount(
        p_id NUMBER,
        p_cust NUMBER,
        p_type VARCHAR2,
        p_balance NUMBER
    ) IS
    BEGIN
        INSERT INTO ACCOUNTS VALUES (p_id, p_cust, p_type, p_balance, SYSDATE);
    END;

    PROCEDURE CloseAccount(
        p_id NUMBER
    ) IS
    BEGIN
        DELETE FROM ACCOUNTS WHERE AccountID = p_id;
    END;

    FUNCTION GetTotalBalance(
        p_cust NUMBER
    ) RETURN NUMBER IS
        v_total NUMBER;
    BEGIN
        SELECT SUM(Balance)
        INTO v_total
        FROM ACCOUNTS
        WHERE CustomerID = p_cust;

        RETURN v_total;
    END;

END AccountOperations;
/