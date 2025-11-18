CREATE TABLE sales (
id SERIAL PRIMARY KEY,
region VARCHAR(20),
amount BIGINT,
sale_date DATE
);
INSERT INTO sales (region, amount, sale_date) VALUES
('North', 1000, '2024-01-01'),
('South', 700, '2024-01-02'),
('North', 500, '2024-01-03'),
('West', NULL, '2024-01-04'),
('South', 900, '2024-01-05'),
('North', 1500, '2024-01-06');

----------------------------------------------------------------------------------

--task 1

SELECT SUM(S.AMOUNT) SUMMA, s.region
FROM sales s
GROUP BY s.region;

SELECT AVG(S.AMOUNT) AVERAGE_SUMMA, s.region
FROM sales s
GROUP BY s.region
HAVING COUNT(*) > 1;

SELECT t.region
FROM (
	SELECT SUM(s.amount), s.region
	FROM sales s 
	GROUP BY s.region
	ORDER BY 1 DESC
	FETCH FIRST 1 ROW ONLY
) t;

SELECT SUM(s.amount), s.region
FROM sales s 
GROUP BY s.region
HAVING SUM(s.amount) > 0;

SELECT SUM(s.amount), s.region
FROM sales s 
GROUP BY s.region
HAVING SUM(s.amount) > AVG(s.amount);

--TASK 2

INSERT INTO students
VALUES ('Dmitriy','Kim',to_date('22.01.1995','dd.mm.yyyy','kim.dmitriy.0122@gmail.com',1));

INSERT INTO students
VALUES ('Dmitriy','Kim',to_date('22.01.1995','dd.mm.yyyy','kim.dmitriy@gmail.com',1));

INSERT INTO students
VALUES ('Zaur','Tregulov',to_date('22.01.1995','dd.mm.yyyy','zaur.tregulov@gmail.com',1));

SELECT count(*), s.first_name||' '||s.last_name
FROM sales s
GROUP BY s.first_name||' '||s.last_name
HAVING count(*) > 1;

SELECT *
FROM sales s
WHERE EXISTS (
	SELECT 1
	FROM sales s1
	WHERE s1.id != s.id
	and s.first_name||' '||s.last_name = s1.first_name||' '||s1.last_name
);

DELETE FROM sales WHERE id IN (
	SELECT id
	FROM sales s
	WHERE EXISTS (
		SELECT 1
		FROM sales s1
		WHERE s.first_name||' '||s.last_name = s1.first_name||' '||s1.last_name
	)
	ORDER BY id
	OFFSET 1
);

---task 3
---инсерты писал в гпт. сорри, очень не хотелось
-- наполняем таблицу groups
INSERT INTO groups (group_id, group_name) VALUES (1, 'Java Beginners');
INSERT INTO groups (group_id, group_name) VALUES (2, 'Python Advanced');
INSERT INTO groups (group_id, group_name) VALUES (3, 'Data Science');

-- наполняем таблицу students
INSERT INTO students (student_id, full_name, age, group_id)
VALUES (101, 'Иван Петров', 20, 1);
INSERT INTO students (student_id, full_name, age, group_id)
VALUES (102, 'Мария Сидорова', 22, 1);
INSERT INTO students (student_id, full_name, age, group_id)
VALUES (103, 'Алексей Ким', 23, 2);

-- наполняем таблицу subjects
INSERT INTO subjects (subject_id, subject_name) VALUES (1, 'Математика');
INSERT INTO subjects (subject_id, subject_name) VALUES (2, 'Программирование');
INSERT INTO subjects (subject_id, subject_name) VALUES (3, 'Базы данных');

-- наполняем таблицу grades
INSERT INTO grades (grade_id, student_id, subject_id, grade)
VALUES (1, 101, 1, 5);  -- Иван Петров по математике

INSERT INTO grades (grade_id, student_id, subject_id, grade)
VALUES (2, 101, 2, 4);  -- Иван Петров по программированию

INSERT INTO grades (grade_id, student_id, subject_id, grade)
VALUES (3, 102, 1, 3);  -- Мария Сидорова по математике

INSERT INTO grades (grade_id, student_id, subject_id, grade)
VALUES (4, 103, 3, 5);  -- Алексей Ким по базам данных

SELECT count(*)
FROM students;

SELECT avg(s.age)
FROM students s;

SELECT min(s.age),max(s.age)
FROM students s;

SELECT count(*)
FROM grades;

SELECT count(s.*), s.group_id
FROM students s
GROUP BY s.group_id;

SELECT avg(s.age), s.group_id
FROM students s
GROUP BY s.group_id;

SELECT avg(g.age), g.subject_id
FROM grades g
GROUP BY g.subject_id;

SELECT COUNT(DISTINCT g.subject_id), g.student_id
FROM grades g
GROUP BY g.student_id
HAVING COUNT(DISTINCT g.subject_id) = (SELECT SUM(*) FROM subjects);

SELECT count(s.*), g.group_name
FROM students s, groups g
WHERE s.group_id = g.id
GROUP BY s.group_id
HAVING count(s.*) > 1;

SELECT avg(g.age), g.subject_id
FROM grades g
GROUP BY g.subject_id
HAVING avg(g.age) > 8;

SELECT s.full_name, avg(g.grade), g.subject_id
FROM students s, grades g
WHERE s.id = g.student_id
GROUP BY s.full_name, g.subject_id
HAVING avg(g.grade) > 8.5