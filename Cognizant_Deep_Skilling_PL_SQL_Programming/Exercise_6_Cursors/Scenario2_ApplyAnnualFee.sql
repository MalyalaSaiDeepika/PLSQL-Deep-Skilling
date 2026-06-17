DECLARE
    CURSOR ApplyAnnualFee IS
        SELECT AccountID, Balance
        FROM ACCOUNTS;

    v_fee NUMBER := 100;

BEGIN
    FOR rec IN ApplyAnnualFee LOOP

        UPDATE ACCOUNTS
        SET Balance = Balance - v_fee,
            LastModified = SYSDATE
        WHERE AccountID = rec.AccountID;

        DBMS_OUTPUT.PUT_LINE(
            'Annual fee deducted from Account ID: ' || rec.AccountID ||
            ' | New Balance: ' || (rec.Balance - v_fee)
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Annual fee applied successfully');
END;
/