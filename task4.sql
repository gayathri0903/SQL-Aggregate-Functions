-- Step 1: Create and use the database
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Step 2: Create employees table
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department_id INT,
    job_title VARCHAR(50),
    salary DECIMAL(10, 2)
);

-- Step 3: Insert sample data
INSERT INTO employees (emp_name, department_id, job_title, salary) VALUES
('Alice', 1, 'Manager', 75000),
('Bob', 1, 'Developer', 60000),
('Charlie', 1, 'Developer', 65000),
('David', 2, 'Manager', 80000),
('Eve', 2, 'Developer', 55000),
('Frank', 2, 'Developer', 58000),
('Grace', 3, 'Manager', 72000),
('Hannah', 3, 'Developer', 50000),
('Ian', 3, 'Developer', 52000),
('Jack', 3, 'Tester', 45000),
('Kara', 3, 'Tester', 47000),
('Leo', 4, 'Manager', 90000);

-- Step 4: Aggregate function queries

-- 1. Total salary of all employees
SELECT SUM(salary) AS total_salary
FROM employees;

-- 2. Average salary by department
SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;

-- 3. Number of employees in each department
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

-- 4. Departments with more than 3 employees
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 3;

-- 5. Highest salary in each department
SELECT department_id, MAX(salary) AS max_salary
FROM employees
GROUP BY department_id;

-- 6. Count of distinct job titles
SELECT COUNT(DISTINCT job_title) AS distinct_job_titles
FROM employees;

-- 7. Average salary rounded to 2 decimal places per department
SELECT department_id, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department_id;