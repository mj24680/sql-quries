USE college;

SHOW TABLES;

CREATE TABLE student_join(
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO student_join (id, name) VALUES (101, "Jawad"), (102, "waleed"), (103, "hanan");

CREATE TABLE course_join(
    id INT PRIMARY KEY,
    course VARCHAR(50)
);

INSERT INTO course_join (id, course) VALUES 
(102, "English"), (105, "Math"), (103, "hanan"), (107, "Computer Science");

SELECT * FROM student_join;
SELECT * FROM course_join;

SELECT * FROM student_join
INNER JOIN course_join
ON student_join.id = course_join.id;

-- alias / nick name

SELECT * FROM student_join as s
INNER JOIN course_join as c
ON s.id = c.id;

-- LEFT Join

SELECT * FROM student_join AS s
LEFT JOIN course_join AS c
ON s.id = c.id;

-- RIGHT Join

SELECT * FROM student_join AS s
RIGHT JOIN course_join AS c
ON s.id = c.id;

-- FULL Join 

SELECT * FROM student_join AS s
LEFT JOIN course_join AS c
ON s.id = c.id
UNION
SELECT * FROM student_join AS s
RIGHT JOIN course_join AS c
ON s.id = c.id;

-- Left Exclusive Join

SELECT * FROM student_join AS s
LEFT JOIN course_join AS c
ON s.id = c.id
WHERE c.id IS NULL;


-- Right Exclusive Join

SELECT * FROM student_join AS s 
RIGHT JOIN course_join AS c
ON s.id = c.id
WHERE s.id Is NULL;

-- Full Exclusive Join

SELECT * FROM student_join AS s
LEFT JOIN course_join AS c
ON s.id = c.id
WHERE c.id IS NULL
UNION
SELECT * FROM student_join AS s 
RIGHT JOIN course_join AS c
ON s.id = c.id
WHERE s.id Is NULL;
