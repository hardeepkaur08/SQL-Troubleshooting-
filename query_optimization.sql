-- Example of using an index to optimize queries
-- Step 1: Create index on department_id
CREATE INDEX idx_department_id ON employees(department_id);

-- Step 2: Example query using the index
SELECT * 
FROM employees 
WHERE department_id = 10;
