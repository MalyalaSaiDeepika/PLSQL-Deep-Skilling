BEGIN
    FOR rec IN (
        SELECT c.CustomerID, c.Name, l.LoanID, l.EndDate
        FROM Customers c
        JOIN Loans l ON c.CustomerID = l.CustomerID
        WHERE l.EndDate <= SYSDATE + 30
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Reminder: Loan ' || rec.LoanID ||
            ' for Customer ' || rec.Name ||
            ' is due on ' || TO_CHAR(rec.EndDate, 'DD-MON-YYYY')
        );

    END LOOP;
END;
/