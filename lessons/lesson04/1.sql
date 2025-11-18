Задания
1. Вывести employee.id, employee.name, department.name — сотрудники без отдела должны показать No Department.
2. Сотрудники, у которых есть менеджер (показать имя сотрудника и имя менеджера).
3. Отделы без сотрудников.
4. Все заказы с именем сотрудника и именем клиента — если employee или customer отсутствует, показывать No Employee / No Customer.
5. Список заказов с товарами: для каждого заказа вывести order_id, product_name, quantity. Показать также заказы без позиций.
6. Для каждого отдела — все заказы (через сотрудников этого отдела); включать отделы с нулём заказов.
7. Найти пары клиентов и продуктов, которые этот клиент никогда не покупал (т.е. построить Cartesian клиент×продукт и исключить реальные покупки).
8. Показать, какие продукты никогда не продавались.
9. Для каждого менеджера — показать суммарную сумму заказов, оформленных его подчинёнными.
10. Общее количество заказов и суммарная выручка (amount).
11. Средняя и максимальная зарплата по отделам.
12. Для каждого заказа — общее количество товаров (sum quantity) и уникальных позиций (count distinct product_id).
13. Топ-3 продукта по суммарной выручке (price*quantity).
14. Количество клиентов, у которых есть хотя бы один заказ.
15. Для каждого отдела — количество сотрудников, средняя зарплата, суммарная сумма заказов (через сотрудников этого отдела).
16. Найти клиентов, чья средняя сумма заказа выше средней по всем заказам.
17. Сформировать полное имя сотрудника
18. Вывести дату заказа в формате DD.MM.YYYY HH24:MI.
19. Найти заказы старше N дней (параметр)
20. Для таблицы employees: заменить NULL в salary на 0 в вычислениях и вывести salary + bonus (bonus = 10% для определённой позиции).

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
SELECT e.id, e.name, NVL(d.name,'No Department')
FROM employee e
LEFT JOIN department d
ON e.department_id = d.id;

--task2
SELECT e.name, e1.manager_id
FROM employee e, employee e1
WHERE 1=1
AND e.manager_id = e1.id;

--task3
SELECT *
FROM department d
WHERE NOT EXISTS (
	SELECT 1
	FROM employee e
	WHERE e.department_id = d.id
);

--task4
SELECT o.id, o.order_date, o.amount, e.name, c.name
FROM orders o
LEFT JOIN employees e
ON o.employee_id = e.id
LEFT JOIN customers c
ON o.customer_id = c.id;

--task5
