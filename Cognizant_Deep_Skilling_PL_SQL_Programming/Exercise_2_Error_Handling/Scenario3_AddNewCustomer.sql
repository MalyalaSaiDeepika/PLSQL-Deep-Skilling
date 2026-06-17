CREATE OR REPLACE PROCEDURE AddNewCustomer (
    c_id IN NUMBER,
    c_name IN VARCHAR2,
    c_dob IN DATE,
    c_balance IN NUMBER
)
IS
BEGIN
    INSERT INTO Customers (
        CustomerID, Name, DOB, Balance, LastModified
    )
    VALUES (
        c_id, c_name, c_dob, c_balance, SYSDATE
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Customer Added Successfully');

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: Customer ID already exists');
        ROLLBACK;

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected Error Occurred');
        ROLLBACK;
END;
/