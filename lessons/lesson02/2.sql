---------------1 TASK
CREATE TABLE customers(
	id INT not null,
	name TEXT,
	email TEXT,
	PRIMARY KEY (id)
	CONSTRAINT unq_email UNIQUE (email)
);

---------------2 TASK
CREATE TABLE orders(
	id INT not null,
	amount INT,
	date DATE,
	customer_id int,
	PRIMARY KEY (id),
	FOREIGN KEY (customer_id) REFERENCES customers(id)
);

------------------------3 task

CREATE TABLE departments(
	id INT,
	name TEXT
)

CREATE TABLE employees(
	id INT,
	name TEXT,
	job TEXT,
	department_id INT,
	FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE set NULL
)

CREATE TABLE categories (
	id INT, 
	name TEXT NOT NULL
);

CREATE TABLE products (
	id INT, 
	name TEXT NOT NULL, 
	price INT, 
	category_id INT
	FOREIGN KEY (category_id) REFERENCES categories(id)
);

ALTER TABLE products ADD CONSTRAINT CHK_PRICE_NEGATIVE CHECK (price < 0);

------------4 TASK (это же в прошлом задании было и так...)
CREATE TABLE customers (
	id INT,
	name TEXT,
	address_id int,
	FOREIGN KEY (address_id) REFERENCES address(id)
);

CREATE TABLE products(
	id serial PRIMARY KEY,
	name TEXT,
	price NUMERIC(10,2)
);

CREATE TABLE orders (
	id SERIAL,
	customer_id INT,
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

---------5 task
CREATE TABLE students (
	id INT, 
	name TEXT, 
	group_id INT,
	PRIMARY KEY(id),
	FOREIGN KEY (group_id) REFERENCES groups(id)
);

CREATE TABLE groups (
	id INT, 
	name TEXT, 
	faculty_id INT,
	PRIMARY KEY(id),
	FOREIGN KEY (faculty_id) REFERENCES faculties(id)
);

CREATE TABLE faculties (
	id INT, 
	name TEXT,
	PRIMARY KEY(id)
);

CREATE TABLE courses (
	id INT, 
	name TEXT, 
	teacher_id INT NOT NULL,
	PRIMARY KEY(id),
	FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE teachers (
	id INT, 
	name TEXT,
	PRIMARY KEY(id)
);

CREATE TABLE student_courses (
	student_id INT, 
	course_id INT, 
	grade INT,
	PRIMARY KEY (student_id, course_id)
);

ALTER TABLE student_courses ADD CONSTRAINT CHK_GRADE (grade between 0 AND 5)

--------------6 task
CREATE TABLE users (
	id INT, 
	name TEXT, 
	email TEXT, 
	created_at DATE,
	PRIMARY KEY(id)
);

CREATE TABLE posts (
	id INT, 
	user_id INT, 
	post_text TEXT, 
	created_at DATE,
	PRIMARY KEY(id),
	FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE 
);

CREATE TABLE comments (
	id, 
	post_id, 
	user_id, 
	text, 
	created_at,
	PRIMARY KEY(id),
	FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE likes (
	user_id, 
	post_id,
	PRIMARY KEY(user_id, post_id),
	FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
	FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
);

---ALTER TABLE posts ADD CONSTRAINT UNQ_POST_BY_USER(user_id, post_text);

