-- Delete duplicate rows based on first_name + last_name
DELETE FROM employees
WHERE emp_id NOT IN (
    SELECT MIN(emp_id)
    FROM employees
    GROUP BY first_name, last_name
);
