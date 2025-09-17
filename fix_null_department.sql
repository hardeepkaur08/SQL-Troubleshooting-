-- PL/SQL block to handle errors (e.g., inserting a duplicate)
BEGIN
    INSERT INTO employees VALUES (1, 'Alice', 'Johnson', 30, 7000);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Duplicate employee ID found, skipping insert.');
END;
/
