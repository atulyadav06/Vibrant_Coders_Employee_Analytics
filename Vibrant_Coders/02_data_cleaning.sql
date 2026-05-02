-- Fix NULL salary
UPDATE employees
SET salary = (
    SELECT avg_salary FROM (
        SELECT AVG(salary) AS avg_salary FROM employees
    ) temp
)
WHERE salary IS NULL;

-- Clean department
UPDATE employees
SET department = TRIM(UPPER(department));

-- Clean names
UPDATE employees
SET name = LOWER(name);

-- Fix date format
ALTER TABLE employees ADD Joining_Date_New DATE;

UPDATE employees
SET Joining_Date_New = STR_TO_DATE(joining_date, '%d-%m-%Y');

ALTER TABLE employees DROP COLUMN joining_date;

ALTER TABLE employees CHANGE Joining_Date_New Joining_Date DATE;