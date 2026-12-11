-- SIMPLE SQL: 15 practice queries
USE pradeep_sql_practice;

-- 01. Display every employee.
SELECT * FROM employees;

-- 02. Display only employee names and job titles.
SELECT employee_name, job_title FROM employees;

-- 03. Find employees working in the Engineering department.
SELECT * FROM employees WHERE department_id = 1;

-- 04. Find employees whose salary is greater than 50000.
SELECT employee_name, salary FROM employees WHERE salary > 50000;

-- 05. Display employees in ascending order of salary.
SELECT employee_name, salary FROM employees ORDER BY salary ASC;

-- 06. Find employees whose name starts with 'P'.
SELECT * FROM employees WHERE employee_name LIKE 'P%';

-- 07. Find employees with salary between 40000 and 70000.
SELECT * FROM employees WHERE salary BETWEEN 40000 AND 70000;

-- 08. Display unique job titles.
SELECT DISTINCT job_title FROM employees;

-- 09. Count the total number of employees.
SELECT COUNT(*) AS total_employees FROM employees;

-- 10. Find the highest salary.
SELECT MAX(salary) AS highest_salary FROM employees;

-- 11. Find the lowest salary.
SELECT MIN(salary) AS lowest_salary FROM employees;

-- 12. Add a new department.
INSERT INTO departments (department_name, location)
VALUES ('Research','Coimbatore');

-- 13. Update the location of the new department.
UPDATE departments SET location = 'Chennai'
WHERE department_name = 'Research';

-- 14. Display active employees only.
SELECT employee_name, email FROM employees WHERE is_active = TRUE;

-- 15. Display the first three employees by employee ID.
SELECT * FROM employees ORDER BY employee_id LIMIT 3;
