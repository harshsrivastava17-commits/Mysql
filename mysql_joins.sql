CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
show tables;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select * from employees;

select 
     e.employee_name,
     d.department_name
     from employees e
     inner join departments d 
on e.department_id = d.department_id;
     
select *
from employees
left join departments
on employees.department_id = departments.department_id;


select *
from departments
Right join employees
on employees.department_id = departments.department_id;	

SELECT
    e.employee_id,
    e.employee_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT *
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT *
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

select *
from employees e
inner join departments d
on e.department_id = d.department_id
where d.location ='Noida';

select *
from employees e
inner join departments d
on e.department_id = d.department_id
where d.department_name = 'IT'
and e.salary > 55000;

select
     e.employee_name,
     d.department_name,
     e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
order by e.salary desc;

SELECT
    e.employee_name,
    d.department_name
FROM employees e
CROSS JOIN departments d;

select *
from employees e
left join departments d
on e.department_id = d.department_id

union

select *
from employees e
right join departments d
on e.department_id = d.department_id;

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 2;

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 2;

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;

SELECT
    e1.employee_name AS employee_1,
    e2.employee_name AS employee_2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
    ON e1.department_id = e2.department_id
    AND e1.employee_id < e2.employee_id;
    
    SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
    AND e.salary > 50000;
    
    SELECT
    m.employee_id,
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS total_direct_reports
FROM employees m
INNER JOIN employees e
    ON m.employee_id = e.manager_id
GROUP BY
    m.employee_id,
    m.employee_name
HAVING COUNT(e.employee_id) >= 2;