create database task6;
use task6;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    salary INT,
    dept_id INT,
    hire_date DATE,
    role VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price INT
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'HR', 'Mumbai'),
(2, 'Finance', 'Delhi'),
(3, 'IT', 'Bangalore'),
(4, 'Marketing', 'Chennai');
INSERT INTO employees (emp_id, name, salary, dept_id, hire_date, role) VALUES
(101, 'Aarav Sharma', 45000, 1, '2020-03-15', 'Executive'),
(102, 'Riya Patel', 52000, 2, '2019-06-20', 'Accountant'),
(103, 'Vihaan Mehta', 75000, 3, '2018-01-10', 'Developer'),
(104, 'Isha Singh', 68000, 3, '2021-09-05', 'Developer'),
(105, 'Kabir Rao', 90000, 2, '2017-11-12', 'Manager'),
(106, 'Saanvi Nair', 40000, 4, '2022-02-18', 'Executive'),
(107, 'Aditya Verma', 30000, 1, '2023-07-01', 'Intern'),
(108, 'Kritika Sethi', 85000, 3, '2016-04-25', 'Manager');
INSERT INTO products (product_id, product_name, category, price) VALUES
(201, 'Laptop', 'Electronics', 55000),
(202, 'Headphones', 'Electronics', 2500),
(203, 'Office Chair', 'Furniture', 7000),
(204, 'Desk', 'Furniture', 12000),
(205, 'Pen', 'Stationery', 20),
(206, 'Notebook', 'Stationery', 50),
(207, 'Monitor', 'Electronics', 13000),
(208, 'Mouse', 'Electronics', 800);
INSERT INTO customers (customer_id, name, city) VALUES
(301, 'Rohan Gupta', 'Mumbai'),
(302, 'Priya Jain', 'Delhi'),
(303, 'Arjun Reddy', 'Hyderabad'),
(304, 'Meera Iyer', 'Chennai'),
(305, 'Ankit Kumar', 'Pune');
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity) VALUES
(401, 301, 201, '2024-01-15', 1),
(402, 302, 203, '2024-02-10', 2),
(403, 303, 207, '2024-02-18', 1),
(404, 304, 205, '2024-03-01', 10),
(405, 301, 202, '2024-03-12', 1),
(406, 302, 206, '2024-03-15', 5),
(407, 305, 204, '2024-03-20', 1),
(408, 303, 208, '2024-04-01', 1),
(409, 301, 207, '2024-04-10', 1);
-- emp earning more than avg sal
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
-- emp working in dept located in mumbai
SELECT name
FROM employees
WHERE dept_id IN (
    SELECT dept_id FROM departments WHERE location = 'Mumbai'
);
-- emp hired after the earlliest hire date
SELECT name, hire_date
FROM employees
WHERE hire_date > (SELECT MIN(hire_date) FROM employees);
-- dept that have atleast one emp
SELECT dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id
);
-- emp with highest sal
SELECT name
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);
-- second highest sal
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);
-- dept where avg sal is more than 50000
SELECT dept_name
FROM departments
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    GROUP BY dept_id
    HAVING AVG(salary) > 50000
);
-- product with price higher than  all A products
SELECT product_name
FROM products
WHERE price > ALL (
    SELECT price FROM products WHERE category = 'A'
);
-- customers who placed more orders than the avg customers
SELECT customer_id
FROM customers
WHERE customer_id IN (
    SELECT customer_id 
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(*) > (
        SELECT AVG(order_count)
        FROM (
            SELECT customer_id, COUNT(*) AS order_count
            FROM orders
            GROUP BY customer_id
        ) sub
    )
);
-- most expensive product in each category
SELECT product_name, category, price
FROM products
WHERE price IN (
    SELECT MAX(price)
    FROM products
    GROUP BY category
);
