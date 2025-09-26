## SQL Task 4: Aggregate Functions & Grouping
## Project Overview

## This project is part of the SQL Developer Internship – Task 4.
## The objective is to use aggregate functions (SUM, AVG, COUNT, MAX, ROUND) and grouping operations (GROUP BY, HAVING, DISTINCT) to summarize and analyze data.

## Table Schema

## We work with a single table Employee:

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    age INT
);

## Sample Data

# Inserted 10 employees across HR, Finance, IT, and Sales:

emp_id	emp_name	department	salary	age
1	Alice	HR	50000.00	29
2	Bob	HR	60000.00	34
3	Charlie	Finance	75000.00	41
4	David	Finance	72000.00	38
5	Eva	IT	90000.00	30
6	Frank	IT	88000.00	28
7	Grace	IT	95000.00	35
8	Helen	Sales	67000.00	32
9	Ian	Sales	69000.00	31
10	Jack	Sales	72000.00	36
## Queries & Explanations
## 1. Count total employees
SELECT COUNT(*) AS total_employees
FROM Employee;


Output: 10 employees

## 2. Find average salary of all employees
SELECT AVG(salary) AS average_salary
FROM Employee;


Output: ~73,900

## 3. Total salary paid in each department
SELECT department, SUM(salary) AS total_salary
FROM Employee
GROUP BY department;


Output Example:

HR → 110000

Finance → 147000

IT → 273000

Sales → 208000

## 4. Average salary by department
SELECT department, AVG(salary) AS avg_salary
FROM Employee
GROUP BY department;

## 5. Number of employees in each department
SELECT department, COUNT(*) AS employee_count
FROM Employee
GROUP BY department;

## 6. Departments with more than 2 employees (HAVING)
SELECT department, COUNT(*) AS employee_count
FROM Employee
GROUP BY department
HAVING COUNT(*) > 2;

## 7. Highest salary in each department
SELECT department, MAX(salary) AS highest_salary
FROM Employee
GROUP BY department;

## 8. Count distinct departments
SELECT COUNT(DISTINCT department) AS distinct_departments
FROM Employee;


Output: 4

## 9. Round average salary to 2 decimals
SELECT department, ROUND(AVG(salary), 2) AS avg_salary_rounded
FROM Employee
GROUP BY department;

## 10. Employees earning above average salary
SELECT emp_name, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

## Deliverables

SQL script: Task4_SQL_script.sql (table creation, data insertion, queries)
Screenshots: Query executions in MySQL Workbench
