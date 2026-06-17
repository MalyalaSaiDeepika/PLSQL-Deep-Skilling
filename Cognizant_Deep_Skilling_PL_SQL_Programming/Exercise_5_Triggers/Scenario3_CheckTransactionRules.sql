BEGIN
    FOR rec IN (
        SELECT LoanID, CustomerID, EndDate
        FROM LOANS
        WHERE EndDate BETWEEN SYSDATE AND SYSDATE + 30
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Reminder: Loan ID ' || rec.LoanID ||
            ' for Customer ' || rec.CustomerID ||
            ' is due on ' || TO_CHAR(rec.EndDate, 'DD-MON-YYYY')
        );

    END LOOP;
END;
/