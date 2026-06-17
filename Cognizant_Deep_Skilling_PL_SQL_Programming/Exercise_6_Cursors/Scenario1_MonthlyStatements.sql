DECLARE
    CURSOR GenerateMonthlyStatements IS
        SELECT AccountID, TransactionID, Amount, TransactionType, TransactionDate
        FROM TRANSACTIONS
        WHERE TRUNC(TransactionDate, 'MM') = TRUNC(SYSDATE, 'MM');

BEGIN
    FOR rec IN GenerateMonthlyStatements LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Account: ' || rec.AccountID ||
            ' | TransactionID: ' || rec.TransactionID ||
            ' | Type: ' || rec.TransactionType ||
            ' | Amount: ' || rec.Amount ||
            ' | Date: ' || TO_CHAR(rec.TransactionDate, 'DD-MON-YYYY')
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Monthly statements generated successfully');
END;
/