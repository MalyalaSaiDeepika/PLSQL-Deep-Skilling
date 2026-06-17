CREATE OR REPLACE FUNCTION CalculateMonthlyInstallment (
    loan_amount IN NUMBER,
    annual_rate IN NUMBER,
    years IN NUMBER
)
RETURN NUMBER
IS
    r NUMBER;
    n NUMBER;
    emi NUMBER;
BEGIN
    -- monthly interest rate
    r := annual_rate / (12 * 100);

    -- total months
    n := years * 12;

    -- EMI formula
    emi := (loan_amount * r * POWER(1 + r, n)) /
           (POWER(1 + r, n) - 1);

    RETURN emi;
END;
/