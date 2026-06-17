DECLARE
    CURSOR UpdateLoanInterestRates IS
        SELECT LoanID, InterestRate
        FROM LOANS;

    v_increment NUMBER := 1;

BEGIN
    FOR rec IN UpdateLoanInterestRates LOOP

        UPDATE LOANS
        SET InterestRate = InterestRate + v_increment
        WHERE LoanID = rec.LoanID;

        DBMS_OUTPUT.PUT_LINE(
            'Loan ID: ' || rec.LoanID ||
            ' | New Interest Rate: ' || (rec.InterestRate + v_increment)
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Interest rates updated successfully');
END;
/