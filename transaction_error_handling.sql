-- Problem: Insert fails midway (half data committed)
-- Solution: Use transactions + rollback

BEGIN
    SAVEPOINT start_trx;

    INSERT INTO Employees (EmployeeID, Name, Position) VALUES (201, 'Bob', 'Manager');
    INSERT INTO Salaries (EmployeeID, Salary) VALUES (201, 80000);

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO start_trx;
        DBMS_OUTPUT.PUT_LINE('Transaction failed: ' || SQLERRM);
END;
