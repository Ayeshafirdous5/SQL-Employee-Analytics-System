-- =====================================================
-- BUSINESS QUESTION 1
-- How many employees are working in each department?
-- =====================================================
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_employees DESC;



-- =====================================================
-- BUSINESS QUESTION 2
-- What is the average salary of each department?
-- =====================================================
SELECT
    d.department_name,
    ROUND(AVG(e.salary),2) AS average_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;


-- =====================================================
-- BUSINESS QUESTION 3
-- Who is the highest-paid employee in the company?
-- =====================================================
SELECT
    first_name,
    last_name,
    job_title,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 1;


-- =====================================================
-- BUSINESS QUESTION 4
-- Who is the lowest-paid employee in the company?
-- =====================================================
SELECT
    first_name,
    last_name,
    job_title,
    salary
FROM employees
ORDER BY salary ASC
LIMIT 1;


-- =====================================================
-- BUSINESS QUESTION 5
-- Which employees earn more than the company’s average salary?
-- =====================================================
SELECT first_name,last_name,job_title,salary
FROM employees
WHERE salary >
(SELECT AVG(salary)
    FROM employees)
ORDER BY salary DESC;


-- =====================================================
-- BUSINESS QUESTION 6
-- Rank employees based on salary (Highest to Lowest).
-- =====================================================
SELECT first_name,last_name,job_title,salary,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employees;


-- =====================================================
-- BUSINESS QUESTION 7
-- What is the total salary expenditure for each department?
-- =====================================================
SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_salary DESC;


-- =====================================================
-- BUSINESS QUESTION 8
-- Which employees are working on more than one project?
-- =====================================================
SELECT e.first_name,e.last_name,
    COUNT(ep.project_id) AS total_projects
FROM employees e
JOIN employee_projects ep
ON e.employee_id = ep.employee_id
GROUP BY e.employee_id,e.first_name,e.last_name
HAVING COUNT(ep.project_id) > 1;


-- =====================================================
-- BUSINESS QUESTION 9
-- How many employees are working on each project?
-- =====================================================
SELECT
    p.project_name,
    COUNT(ep.employee_id) AS total_employees
FROM projects p
LEFT JOIN employee_projects ep
ON p.project_id = ep.project_id
GROUP BY p.project_name
ORDER BY total_employees DESC;


-- =====================================================
-- BUSINESS QUESTION 10
-- Which employees are not assigned to any project?
-- =====================================================
SELECT
    e.employee_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name
FROM employees e
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
WHERE ep.project_id IS NULL;


-- =====================================================
-- BUSINESS QUESTION 11
-- Which employees are working on multiple projects?
-- =====================================================
SELECT e.employee_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    COUNT(ep.project_id) AS total_projects
FROM employees e
JOIN employee_projects ep
ON e.employee_id = ep.employee_id
GROUP BY e.employee_id,employee_name
HAVING COUNT(ep.project_id) > 1
ORDER BY total_projects DESC;


-- =====================================================
-- BUSINESS QUESTION 12
-- Show every employee along with their project name
-- =====================================================
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee_name,p.project_name,ep.role
FROM employee_projects ep
JOIN employees e
ON ep.employee_id = e.employee_id
JOIN projects p
ON ep.project_id = p.project_id
ORDER BY employee_name;


-- =====================================================
-- BUSINESS QUESTION 13
-- Which projects have more than 5 employees?
-- =====================================================
SELECT
    p.project_name,
    COUNT(ep.employee_id) AS total_employees
FROM projects p
JOIN employee_projects ep
ON p.project_id = ep.project_id
GROUP BY p.project_name
HAVING COUNT(ep.employee_id) > 5;


-- =====================================================
-- BUSINESS QUESTION 14
-- Show all employees with department and project details
-- =====================================================
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee_name,d.department_name,p.project_name,ep.role
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
LEFT JOIN projects p
ON ep.project_id = p.project_id
ORDER BY department_name, employee_name;

-- =====================================================
-- BUSINESS QUESTION 15
-- Which employees belong to Low, Medium, High, and Executive salary categories?
-- =====================================================
SELECT employee_id,CONCAT(first_name,' ',last_name) AS employee_name,salary,
    CASE
        WHEN salary < 45000 THEN 'Low Salary'
        WHEN salary BETWEEN 45000 AND 64999 THEN 'Medium Salary'
        WHEN salary BETWEEN 65000 AND 84999 THEN 'High Salary'
        ELSE 'Executive'
    END AS salary_category
FROM employees
ORDER BY salary DESC;


-- =====================================================
-- BUSINESS QUESTION 16
-- Which employees earn more than the average salary of their own department?
-- ====================================================
WITH DepartmentAverage AS
(SELECT department_id,AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id)
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,d.department_name,e.salary,da.avg_salary
FROM employees e
JOIN DepartmentAverage da
ON e.department_id = da.department_id
JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > da.avg_salary
ORDER BY e.salary DESC;


-- =====================================================
-- BUSINESS QUESTION 17
-- What is the salary ranking of employees within their respective departments?
-- ====================================================
SELECT d.department_name,CONCAT(e.first_name,' ',e.last_name) AS employee_name,e.salary,
    RANK() OVER
    (PARTITION BY e.department_id 
    ORDER BY e.salary DESC
    ) AS salary_rank
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
ORDER BY
    d.department_name,
    salary_rank;
    

-- =====================================================
-- BUSINESS QUESTION 18
-- Can we create a reusable HR report containing employee, department, and manager information?
-- ====================================================
CREATE VIEW employee_summary AS
SELECT e.employee_id, CONCAT(e.first_name,' ',e.last_name) AS employee_name,d.department_name,e.job_title,e.salary,
    CONCAT(m.first_name,' ',m.last_name) AS manager_name
FROM employees e
LEFT JOIN departments d
ON e.department_id=d.department_id
LEFT JOIN employees m
ON e.manager_id=m.employee_id;

SELECT *
FROM employee_summary;



-- =====================================================
-- BUSINESS QUESTION 19
-- Can HR generate a reusable report showing all employees of a specific department?
-- ====================================================
DELIMITER $$
CREATE PROCEDURE GetDepartmentEmployees
(IN dept_name VARCHAR(50))
BEGIN
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,
	e.job_title,d.department_name,e.salary,e.joining_date
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = dept_name
ORDER BY e.salary DESC;
END $$
DELIMITER ;

CALL GetDepartmentEmployees('Finance');


-- =====================================================
-- BUSINESS QUESTION 20
-- What are the company's key HR metrics?
-- ====================================================
SELECT
(SELECT COUNT(*) FROM employees) AS Total_Employees,
(SELECT COUNT(*) FROM departments) AS Total_Departments,
(SELECT COUNT(*) FROM projects) AS Total_Projects,
(SELECT ROUND(AVG(salary),2)
FROM employees) AS Average_Salary,
(SELECT MAX(salary)
FROM employees) AS Highest_Salary,
(SELECT MIN(salary)
FROM employees) AS Lowest_Salary,
(SELECT SUM(salary)
FROM employees) AS Total_Payroll;


-- =====================================================
-- Top 5 Highest Paid Employees
-- ====================================================
SELECT
CONCAT(first_name,' ',last_name) AS employee_name,
job_title,
salary
FROM employees
ORDER BY salary DESC
LIMIT 5;