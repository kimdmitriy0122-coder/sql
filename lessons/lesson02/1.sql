CREATE TABLE orders (
id SERIAL,
customer_id serial,
PRIMARY KEY (id),
FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
order_id INT,
product_id INT,
quantity INT,
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (product_id) REFERENCES products(id),
FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE customers (
id SERIAL,
name TEXT,
address_id int,
PRIMARY KEY (id),
FOREIGN KEY (address_id) REFERENCES address(id)
);

CREATE TABLE products(
id serial,
name TEXT,
price NUMERIC(10,2)
PRIMARY KEY (id)
);

CREATE TABLE address(
id INT,
city TEXT,
region TEXT,
PRIMARY KEY(id)
)