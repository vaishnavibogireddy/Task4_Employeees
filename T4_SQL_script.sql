CREATE DATABASE EMPLOYEEES;
USE EMPLOYEEES;
 -- 1. Drop table if exists (for re-runs)
DROP TABLE IF EXISTS Employee;

-- 2. Create Employee table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    age INT
);

-- 3. Insert sample data
INSERT INTO Employee (emp_id, emp_name, department, salary, age) VALUES
(1, 'Alice', 'HR', 50000, 29),
(2, 'Bob', 'HR', 60000, 34),
(3, 'Charlie', 'Finance', 75000, 41),
(4, 'David', 'Finance', 72000, 38),
(5, 'Eva', 'IT', 90000, 30),
(6, 'Frank', 'IT', 88000, 28),
(7, 'Grace', 'IT', 95000, 35),
(8, 'Helen', 'Sales', 67000, 32),
(9, 'Ian', 'Sales', 69000, 31),
(10, 'Jack', 'Sales', 72000, 36);

-------------------------------------------------------
-- 4. Apply Aggregate Functions & Grouping
-------------------------------------------------------

-- Count total employees
SELECT COUNT(*) AS total_employees
FROM Employee;

-- Find average salary of all employees
SELECT AVG(salary) AS average_salary
FROM Employee;

-- Find total salary paid in each department
SELECT department, SUM(salary) AS total_salary
FROM Employee
GROUP BY department;

-- Find average salary by department
SELECT department, AVG(salary) AS avg_salary
FROM Employee
GROUP BY department;

-- Find number of employees in each department
SELECT department, COUNT(*) AS employee_count
FROM Employee
GROUP BY department;

-- Filter departments with more than 2 employees
SELECT department, COUNT(*) AS employee_count
FROM Employee
GROUP BY department
HAVING COUNT(*) > 2;

-- Find the highest salary in each department
SELECT department, MAX(salary) AS highest_salary
FROM Employee
GROUP BY department;

-- Find distinct departments
SELECT COUNT(DISTINCT department) AS distinct_departments
FROM Employee;

-- Round average salary to 2 decimals
SELECT department, ROUND(AVG(salary), 2) AS avg_salary_rounded
FROM Employee
GROUP BY department;

-- Find employees with salary greater than overall average
SELECT emp_name, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);
