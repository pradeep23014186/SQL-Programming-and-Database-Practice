-- MEDIUM SQL: 15 practice queries
USE pradeep_sql_practice;

-- 16. Show each employee with their department name.
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 17. Show all departments, including departments without employees.
SELECT d.department_name, e.employee_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

-- 18. Count employees in each department.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 19. Find departments having more than one employee.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 1;

-- 20. Calculate the average salary in each department.
SELECT d.department_name, ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 21. Find employees earning more than the company average salary.
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 22. Find the second-highest distinct salary.
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 23. Display employee names and their manager names (self join).
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 24. Show project names and the number of assigned team members.
SELECT p.project_name, COUNT(pm.employee_id) AS member_count
FROM projects p
LEFT JOIN project_members pm ON p.project_id = pm.project_id
GROUP BY p.project_id, p.project_name;

-- 25. Find users who have uploaded at least one document.
SELECT DISTINCT u.user_id, u.full_name
FROM users u
JOIN documents d ON u.user_id = d.user_id;

-- 26. Count documents by processing status.
SELECT processing_status, COUNT(*) AS document_count
FROM documents
GROUP BY processing_status;

-- 27. Find documents with more than 10 pages.
SELECT file_name, page_count
FROM documents
WHERE page_count > 10
ORDER BY page_count DESC;

-- 28. Find the average response time for document questions.
SELECT ROUND(AVG(response_time_seconds), 2) AS average_response_seconds
FROM document_queries;

-- 29. Show code reviews with the user's name and project name.
SELECT u.full_name, p.project_name, cr.language_name, cr.quality_score
FROM code_reviews cr
JOIN users u ON cr.user_id = u.user_id
LEFT JOIN projects p ON cr.project_id = p.project_id;

-- 30. Categorise code reviews based on their quality score.
SELECT review_id, quality_score,
       CASE
           WHEN quality_score >= 90 THEN 'Excellent'
           WHEN quality_score >= 75 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS review_category
FROM code_reviews;
