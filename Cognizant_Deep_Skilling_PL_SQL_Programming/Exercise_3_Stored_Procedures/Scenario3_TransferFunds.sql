CREATE OR REPLACE PROCEDURE TransferFunds (
    from_acc IN NUMBER,
    to_acc IN NUMBER,
    amt IN NUMBER
)
IS
    from_balance NUMBER;
BEGIN
    -- get source balance
    SELECT Balance INTO from_balance
    FROM Accounts
    WHERE AccountID = from_acc;

    -- check balance
    IF from_balance < amt THEN
        DBMS_OUTPUT.PUT_LINE('Insufficient Balance');
        RETURN;
    END IF;

    -- deduct money
    UPDATE Accounts
    SET Balance = Balance - amt
    WHERE AccountID = from_acc;

    -- add money
    UPDATE Accounts
    SET Balance = Balance + amt
    WHERE AccountID = to_acc;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Transfer Successful');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error Occurred During Transfer');
END;
/