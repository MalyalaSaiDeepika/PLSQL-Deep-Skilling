CREATE OR REPLACE FUNCTION HasSufficientBalance (
    acc_id IN NUMBER,
    amt IN NUMBER
)
RETURN BOOLEAN
IS
    bal NUMBER;
BEGIN
    SELECT Balance INTO bal
    FROM Accounts
    WHERE AccountID = acc_id;

    IF bal >= amt THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END;
/