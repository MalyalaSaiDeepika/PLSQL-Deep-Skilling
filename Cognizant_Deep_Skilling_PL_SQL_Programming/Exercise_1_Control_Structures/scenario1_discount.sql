-- Scenario 1: Apply 1% discount for customers above 60 years

DECLARE
    CURSOR c1 IS
        SELECT CustomerID, DOB, Balance FROM Customers;

    v_age NUMBER;
BEGIN
    FOR rec IN c1 LOOP

        v_age := TRUNC(MONTHS_BETWEEN(SYSDATE, rec.DOB) / 12);

        IF v_age > 60 THEN
            UPDATE Customers
            SET Balance = Balance - (Balance * 0.01)
            WHERE CustomerID = rec.CustomerID;
        END IF;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Interest discount applied successfully');
END;
/