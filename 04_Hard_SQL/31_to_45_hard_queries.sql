-- HARD SQL: 15 practice queries (MySQL 8.0+)
USE pradeep_sql_practice;

-- 31. Rank employees by salary within each department.
SELECT employee_name, department_id, salary,
       DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
FROM employees;

-- 32. Find the top two paid employees in each department.
WITH ranked_employees AS (
    SELECT employee_name, department_id, salary,
           DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
    FROM employees
)
SELECT employee_name, department_id, salary
FROM ranked_employees
WHERE salary_rank <= 2;

-- 33. Calculate a running total of code review issues by review date.
SELECT review_id, reviewed_at, issue_count,
       SUM(issue_count) OVER (ORDER BY reviewed_at, review_id) AS running_issue_total
FROM code_reviews;

-- 34. Compare each employee salary with the average salary of their department.
SELECT employee_name, department_id, salary,
       ROUND(AVG(salary) OVER (PARTITION BY department_id), 2) AS department_average,
       ROUND(salary - AVG(salary) OVER (PARTITION BY department_id), 2) AS difference_from_average
FROM employees;

-- 35. Find users who have never uploaded a document.
SELECT u.user_id, u.full_name
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM documents d WHERE d.user_id = u.user_id
);

-- 36. Find the latest document uploaded by each user.
WITH latest_docs AS (
    SELECT d.*,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY uploaded_at DESC, document_id DESC) AS row_num
    FROM documents d
)
SELECT user_id, file_name, uploaded_at
FROM latest_docs
WHERE row_num = 1;

-- 37. Find projects whose review quality average is above the overall review average.
SELECT p.project_name, ROUND(AVG(cr.quality_score), 2) AS project_average
FROM projects p
JOIN code_reviews cr ON p.project_id = cr.project_id
GROUP BY p.project_id, p.project_name
HAVING AVG(cr.quality_score) > (SELECT AVG(quality_score) FROM code_reviews);

-- 38. Find the most frequently used programming language in code reviews.
WITH language_counts AS (
    SELECT language_name, COUNT(*) AS review_count
    FROM code_reviews
    GROUP BY language_name
),
ranked_languages AS (
    SELECT language_name, review_count,
           DENSE_RANK() OVER (ORDER BY review_count DESC) AS language_rank
    FROM language_counts
)
SELECT language_name, review_count
FROM ranked_languages
WHERE language_rank = 1;

-- 39. Show each department's salary contribution as a percentage of total payroll.
SELECT d.department_name,
       SUM(e.salary) AS department_payroll,
       ROUND(100 * SUM(e.salary) / (SELECT SUM(salary) FROM employees), 2) AS payroll_percentage
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 40. Find employees earning more than their department average using a CTE.
WITH department_salary AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.employee_name, e.salary, ds.avg_salary
FROM employees e
JOIN department_salary ds ON e.department_id = ds.department_id
WHERE e.salary > ds.avg_salary;

-- 41. Find documents that have received more than one question.
SELECT d.document_id, d.file_name, COUNT(q.query_id) AS question_count
FROM documents d
JOIN document_queries q ON d.document_id = q.document_id
GROUP BY d.document_id, d.file_name
HAVING COUNT(q.query_id) > 1;

-- 42. Find the second most recent code review for each user.
WITH review_order AS (
    SELECT review_id, user_id, reviewed_at, language_name,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY reviewed_at DESC, review_id DESC) AS rn
    FROM code_reviews
)
SELECT user_id, review_id, reviewed_at, language_name
FROM review_order
WHERE rn = 2;

-- 43. Create a view showing project review summaries.
CREATE OR REPLACE VIEW project_review_summary AS
SELECT p.project_id, p.project_name,
       COUNT(cr.review_id) AS total_reviews,
       ROUND(AVG(cr.quality_score), 2) AS average_quality,
       SUM(cr.issue_count) AS total_issues
FROM projects p
LEFT JOIN code_reviews cr ON p.project_id = cr.project_id
GROUP BY p.project_id, p.project_name;

-- 44. Query the project review summary view.
SELECT * FROM project_review_summary
ORDER BY average_quality DESC;

-- 45. Find users whose average document-query response time is faster than the overall average.
SELECT u.user_id, u.full_name, ROUND(AVG(q.response_time_seconds), 2) AS user_average_seconds
FROM users u
JOIN documents d ON u.user_id = d.user_id
JOIN document_queries q ON d.document_id = q.document_id
GROUP BY u.user_id, u.full_name
HAVING AVG(q.response_time_seconds) < (
    SELECT AVG(response_time_seconds) FROM document_queries
);
