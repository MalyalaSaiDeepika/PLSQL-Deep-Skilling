CREATE OR REPLACE PACKAGE BODY CustomerManagement AS

    PROCEDURE AddCustomer(
        p_id NUMBER,
        p_name VARCHAR2,
        p_dob DATE,
        p_balance NUMBER
    ) IS
    BEGIN
        INSERT INTO CUSTOMERS VALUES (p_id, p_name, p_dob, p_balance, SYSDATE);
    END;

    PROCEDURE UpdateCustomer(
        p_id NUMBER,
        p_balance NUMBER
    ) IS
    BEGIN
        UPDATE CUSTOMERS
        SET Balance = p_balance
        WHERE CustomerID = p_id;
    END;

    FUNCTION GetBalance(
        p_id NUMBER
    ) RETURN NUMBER IS
        v_balance NUMBER;
    BEGIN
        SELECT Balance INTO v_balance
        FROM CUSTOMERS
        WHERE CustomerID = p_id;

        RETURN v_balance;
    END;

END CustomerManagement;
/