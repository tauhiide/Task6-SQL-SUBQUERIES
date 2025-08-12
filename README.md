The aim of this task is to demonstrate advanced SQL query skills using different types of subqueries and nested queries in MySQL, including scalar, correlated, IN, EXISTS, and derived tables.

 task6.sql # All table creation, sample data, and queries
 README.md # Documentation and explanations
 screenshots # Query outputs for proof

# Tools Used
MySQL Workbench / DB Browser for SQLite

MySQL 8.0+ (with support for window functions like RANK())

# Database Schema
Departments Table:
dept_id | dept_name | location
1 | HR | Mumbai
2 | IT | Bengaluru
3 | Finance | Delhi
4 | R&D | Hyderabad

Employees Table:
emp_id | emp_name | dept_id | salary | hire_date
1 | Alice | 2 | 120000 | 2018-06-12
2 | Bob | 2 | 90000 | 2016-03-22
3 | Charlie | 1 | 50000 | 2012-07-15
4 | David | 3 | 110000 | 2019-01-05
5 | Eva | 3 | 95000 | 2009-11-23
6 | Frank | 4 | 150000 | 2020-05-17
7 | Grace | 4 | 135000 | 2014-08-29

Projects Table:
project_id | project_name | dept_id | budget
1 | Payroll System | 1 | 200000
2 | Cloud Migration | 2 | 1500000
3 | Tax Automation | 3 | 800000
4 | AI Research | 4 | 2500000

Timesheets Table:
emp_id | project_id | hours_worked
1 | 2 | 120
2 | 2 | 100
3 | 1 | 90
4 | 3 | 140
5 | 3 | 80
6 | 4 | 200
7 | 4 | 160

# Subqueries & Nested Queries Demonstrated
1️) Scalar Subquery in SELECT:
SELECT e.emp_id, e.emp_name, e.salary,
(SELECT ROUND(AVG(salary), 2)
FROM employees
WHERE dept_id = e.dept_id) AS dept_avg_salary
FROM employees e;

2️) Correlated Subquery in WHERE:
SELECT emp_id, emp_name, salary
FROM employees e
WHERE salary > (
SELECT AVG(salary)
FROM employees
WHERE dept_id = e.dept_id
);

3️) Subquery with IN:
SELECT emp_id, emp_name
FROM employees
WHERE emp_id IN (
SELECT DISTINCT t.emp_id
FROM timesheets t
JOIN projects p ON t.project_id = p.project_id
WHERE p.budget > 1000000
);

4️) EXISTS Clause:
SELECT dept_id, dept_name
FROM departments d
WHERE EXISTS (
SELECT 1
FROM employees e
WHERE e.dept_id = d.dept_id
AND e.salary > 90000
);

5️) Derived Table in FROM:
SELECT dept_id, emp_name, salary
FROM (
SELECT e.*, RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
FROM employees e
) ranked
WHERE rnk <= 2
ORDER BY dept_id, salary DESC;

6️) Nested Subquery:
SELECT emp_id, emp_name, salary, dept_id
FROM employees e
WHERE salary > (
SELECT MAX(salary)
FROM employees
WHERE dept_id = e.dept_id
AND hire_date < '2015-01-01'
);


 #Interview Question Answers with Examples
1)What is a subquery?

A query inside another query.
Example: SELECT emp_name FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

2)Difference between subquery and join?

Subquery is nested; join merges tables in same query.

3)What is a correlated subquery?

A subquery that depends on the outer query.

4)Can subqueries return multiple rows?

Yes, with IN, ANY, ALL.

5)How does EXISTS work?

Returns TRUE if subquery returns at least one row.

6)How is performance affected?

Sometimes slower than joins; indexing helps.

7)What is scalar subquery?

Returns a single value.

8)Where can we use subqueries?

SELECT, WHERE, FROM clauses.

9)Can a subquery be in FROM?

Yes, it's called a derived table.

10)What is a derived table?

A subquery treated as a table in FROM clause.
