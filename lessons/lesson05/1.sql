CREATE TABLE departments (
id SERIAL PRIMARY KEY,
name VARCHAR(50) NOT NULL,
location VARCHAR(50)
);
CREATE TABLE employees (
id SERIAL PRIMARY KEY,
name VARCHAR(50) NOT NULL,
position VARCHAR(50),
salary NUMERIC(10,2),
department_id INTEGER REFERENCES departments(id) ON DELETE SET NULL,
manager_id INTEGER REFERENCES employees(id) ON DELETE SET NULL
);
CREATE TABLE customers (
id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
city VARCHAR(50)
);
CREATE TABLE orders (
id SERIAL PRIMARY KEY,
order_date DATE NOT NULL,
amount NUMERIC(10,2),
employee_id INTEGER REFERENCES employees(id) ON DELETE SET NULL,
customer_id INTEGER REFERENCES customers(id) ON DELETE SET NULL
);
CREATE TABLE products (
id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
price NUMERIC(10,2)
);
CREATE TABLE order_items (
id SERIAL PRIMARY KEY,
order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
product_id INTEGER REFERENCES products(id) ON DELETE SET NULL,
quantity INTEGER NOT NULL
);
--task1
SELECT * 
FROM employees e
WHERE e.salary > (SELECT AVG(e1.salary) FROM employees e1);

--task2
SELECT * 
FROM products e
WHERE e.price > (SELECT AVG(e1.price) FROM products e1);

--task3
SELECT d.name
FROM departments d
WHERE EXISTS (
	SELECT 1
	FROM employees e
	WHERE e.department_id = d.id
	AND e.salary > 10000
);

--TASK4
WITH t AS(
	SELECT o.product_id, COUNT(o.product_id) max_product
	FROM order_items o
	ORDER BY 2 DESC
	FETCH FIRST 1 ROWS ONLY
)
SELECT p.*, t.max_product
FROM products p, t
WHERE 1=1
AND p.id = t.product_id;

--task5
SELECT e.name, SUM(oi.quantity)
FROM employees e, orders o, order_items oi
WHERE e.id = o.employee_id
AND oi.order_id = o.id;

--task6
SELECT (SELECT AVG(e.salary) FROM employees e WHERE e.department_id = d.id), d.name
FROM departments d
ORDER BY 1
FETCH FIRST 3 ROWS ONLY;

--TASK7
SELECT *
FROM customers c
WHERE NOT EXISTS (
	SELECT 1
	FROM orders o
	WHERE o.customer_id = c.id
);

--TASK8
SELECT *
FROM employees e
WHERE 1=1
AND EXISTS(
	SELECT 1
	FROM employees e1
	WHERE e1.id = e.manager_id
	AND e1.salary < e.salary
);

--TASK9
SELECT *
FROM departments d
WHERE 1=1
AND NOT EXISTS(
	SELECT 1
	FROM employees e
	WHERE d.id = e.department_id
	AND e.salary < 5000
);