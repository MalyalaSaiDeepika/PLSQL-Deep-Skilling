CREATE OR REPLACE PROCEDURE UpdateSalary (
    emp_id IN NUMBER,
    percent IN NUMBER
)
IS
    emp_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO emp_count
    FROM Employees
    WHERE EmployeeID = emp_id;

    IF emp_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Employee ID does not exist');
        RETURN;
    END IF;

    UPDATE Employees
    SET Salary = Salary + (Salary * percent / 100)
    WHERE EmployeeID = emp_id;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Salary Updated Successfully');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error Occurred During Salary Update');
END;
/