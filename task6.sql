
CREATE DATABASE TASK6;
USE TASK6;


CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);


CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(50),
    dept_id INT,
    budget DECIMAL(12,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


CREATE TABLE timesheets (
    emp_id INT,
    project_id INT,
    hours_worked INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);


INSERT INTO departments (dept_name, location) VALUES
('HR', 'Mumbai'),
('IT', 'Bengaluru'),
('Finance', 'Delhi'),
('R&D', 'Hyderabad');


INSERT INTO employees (emp_name, dept_id, salary, hire_date) VALUES
('Alice', 2, 120000, '2018-06-12'),
('Bob', 2, 90000, '2016-03-22'),
('Charlie', 1, 50000, '2012-07-15'),
('David', 3, 110000, '2019-01-05'),
('Eva', 3, 95000, '2009-11-23'),
('Frank', 4, 150000, '2020-05-17'),
('Grace', 4, 135000, '2014-08-29');

-- Insert sample projects
INSERT INTO projects (project_name, dept_id, budget) VALUES
('Payroll System', 1, 200000),
('Cloud Migration', 2, 1500000),
('Tax Automation', 3, 800000),
('AI Research', 4, 2500000);

-- Insert sample timesheets
INSERT INTO timesheets (emp_id, project_id, hours_worked) VALUES
(1, 2, 120),
(2, 2, 100),
(3, 1, 90),
(4, 3, 140),
(5, 3, 80),
(6, 4, 200),
(7, 4, 160);

# Q1) Scalar Subq
SELECT e.emp_id, e.emp_name, e.salary,
       (SELECT ROUND(AVG(salary), 2)
        FROM employees
        WHERE dept_id = e.dept_id) AS dept_avg_salary
FROM employees e;

#Q2) Correlated Subquery
SELECT emp_id, emp_name, salary
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE dept_id = e.dept_id
);

#Q3) IN Subquery
SELECT emp_id, emp_name
FROM employees
WHERE emp_id IN (
    SELECT DISTINCT t.emp_id
    FROM timesheets t
    JOIN projects p ON t.project_id = p.project_id
    WHERE p.budget > 1000000
);

#Q4) EXISTS Subquery
SELECT dept_id, dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
      AND e.salary > 90000
);

# Derived Table in FROM
SELECT dept_id, emp_name, salary
FROM (
    SELECT e.*, RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
    FROM employees e
) ranked
WHERE rnk <= 2
ORDER BY dept_id, salary DESC;

#Q5) Nested Subquery
SELECT emp_id, emp_name, salary, dept_id
FROM employees e
WHERE salary > (
    SELECT MAX(salary)
    FROM employees
    WHERE dept_id = e.dept_id
      AND hire_date < '2015-01-01'
);
# I ANSWERED ALL INTERVIEW QUETIONS WITH THE HELP OF QUERIES
# Q1. What is a subquery?
# Example:
SELECT emp_name
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

# Q2. Difference between subquery and join?
# Subquery example (nested):
SELECT emp_name FROM employees
WHERE dept_id IN (SELECT dept_id FROM departments WHERE location = 'Bengaluru');

#Q3) Join example:
SELECT e.emp_name FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE d.location = 'Bengaluru';

# Q3) What is a correlated subquery?

SELECT emp_name, salary
FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees WHERE dept_id = e.dept_id);

# Q4) Can subqueries return multiple rows?
# Yes, in IN:
SELECT emp_name FROM employees
WHERE dept_id IN (SELECT dept_id FROM departments);

# Q5) How does EXISTS work?
SELECT dept_name FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id);

# Q6) How is performance affected by subqueries?
# (Answer in README: Sometimes slower than joins, but can be optimized with indexes.)

# Q7. What is scalar subquery?
SELECT emp_name, (SELECT MAX(salary) FROM employees) AS max_salary
FROM employees;

# Q8) Where can we use subqueries?
# SELECT, WHERE, FROM:
SELECT * FROM (SELECT * FROM employees WHERE salary > 100000) AS high_salary_emps;

 #Q9) Can a subquery be in FROM clause?
# Yes 
SELECT dept_id, COUNT(*) AS emp_count
FROM (SELECT * FROM employees WHERE salary > 80000) AS temp
GROUP BY dept_id;


