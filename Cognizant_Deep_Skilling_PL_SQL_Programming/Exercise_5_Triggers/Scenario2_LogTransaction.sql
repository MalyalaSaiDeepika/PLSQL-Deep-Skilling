BEGIN
    FOR rec IN (SELECT CustomerID, Balance FROM CUSTOMERS) LOOP

        IF rec.Balance > 10000 THEN
            UPDATE CUSTOMERS
            SET IsVIP = 'TRUE'
            WHERE CustomerID = rec.CustomerID;
        ELSE
            UPDATE CUSTOMERS
            SET IsVIP = 'FALSE'
            WHERE CustomerID = rec.CustomerID;
        END IF;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('VIP status updated successfully');
END;
/