CREATE DATABASE IF NOT EXISTS college;

USE college;

CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS department(
	id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS teacher(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    dep_id INT,
    FOREIGN KEY (dep_id) REFERENCES department(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

DROP TABLE teacher;

INSERT INTO department
VALUES (101, "English"), (102, "IT");

INSERT INTO teacher
VALUES (101, "Jawad", 101), (102, "Ahmed", 102);

SELECT * FROM department;

SELECT * FROM teacher;

UPDATE department
SET id = 103
WHERE id = 102;

INSERT INTO student (rollno, name, marks, grade, city) 
VALUES (101, "Jawad", 78, "C", "Rawalpindi"),
(102, "Waleed", 92, "A", "Islamabad"),
(103, "Ahmed", 85, "B", "Lahore"),
(104, "Talha", 67, "D", "Karachi"),
(105, "Hanan", 95, "A", "Rawalpindi"),
(106, "Usman", 82, "B", "Islamabad"),
(107, "Hamza", 75, "C", "Lahore"),
(108, "Bilal", 58, "F", "Multan"),
(109, "Ali", 88, "B", "Karachi"),
(110, "Hassan", 91, "A", "Rawalpindi");

SELECT * FROM student;

SELECT name, marks FROM student;

SELECT DISTINCT city from student;

-- where clause

SELECT * FROM student WHERE marks > 80;

-- club two conditions
SELECT * 
FROM student
WHERE marks > 80 AND city = "ISLAMABAD";

-- operators
-- arithmetic
SELECT *
FROM student
WHERE marks + 10 > 100;

-- comparison
SELECT *
FROM student
WHERE marks >= 93;

-- logical (AND, OR, NOT, IN, BETWEEN, ALL, LIKE, ANY)
SELECT * 
FROM student
WHERE marks > 80 AND city = "ISLAMABAD";

SELECT * 
FROM student
WHERE marks > 80 OR city = "ISLAMABAD";

SELECT * 
FROM student
WHERE marks BETWEEN 81 AND 85;

SELECT * 
FROM student
WHERE city IN ("Islamabad", "Rawalpindi", "Lahore", "Karachi", "Sangla");

SELECT * 
FROM student
WHERE city NOT IN ("Islamabad", "Rawalpindi", "Lahore");

-- bitwise, generally not used. 

-- limit clause
SELECT * from student
WHERE marks > 75
LIMIT 5;

-- order by clause
SELECT * FROM student
ORDER BY city ASC;

SELECT * FROM student
ORDER BY marks DESC
LIMIT 5;

-- Aggregate functions - calculation on set of values -> single value

-- COUNT, MAX, MIN, SUM, AVG

SELECT MAX(marks) FROM student;

SELECT MIN(marks) FROM student;

SELECT AVG(marks) FROM student;

SELECT COUNT(rollno) FROM student;

-- group by clause - groups rows that have the same value

SELECT city, COUNT(rollno) FROM student GROUP BY city;

-- practice question 01
-- find average marks in each city in ascending order
SELECT city, AVG(marks) FROM student GROUP BY city ORDER BY city;

-- sort on the basis of average marks
SELECT city, AVG(marks) FROM student GROUP BY city ORDER BY AVG(marks);

-- how many students got A grade, How many got B and so on
SELECT grade, COUNT(rollno) FROM student GROUP BY grade;


-- having clause -> apply some conditions like where 

-- practice question 02
-- count number if students in each city where max marks cross 90

SELECT city, COUNT(rollno)
FROM student
GROUP BY city
HAVING MAX(marks) > 90;

-- General Order of clauses
SELECT city 
FROM student
WHERE grade = 'A'
GROUP BY city
HAVING MAX(marks) >= 90
ORDER BY city DESC;

-- UPDATE - update existing rows
-- set A grade to outstanding O grade

UPDATE student
SET grade = 'O' 
WHERE grade = 'A';

-- existing safe mode
Set SQL_SAFE_UPDATES = 0;

SELECT * FROM student;

-- wrong marks added accidently, fix it.
UPDATE student
SET marks = 42
WHERE rollno = '109';

-- update grade as well
UPDATE student
SET grade = 'F'
WHERE rollno = '109';

-- increase 1 marks of all students
UPDATE student
set marks = marks + 1;

-- DELETE 

DELETE FROM student WHERE marks < 44;

-- ALTER 

ALTER TABLE student
ADD COLUMN age INT;

SELECT * FROM student;

ALTER TABLE student
DROP COLUMN age;

ALTER TABLE student
RENAME TO stu;

ALTER TABLE student
MODIFY COLUMN age VARCHAR(2); -- modify column's data type or constraint 

ALTER TABLE student
CHANGE COLUMN age std_age INT NOT NULL;

-- 07 December, 2026 - Monday

ALTER TABLE student
ADD COLUMN age INT NOT NULL DEFAULT 20;

-- TRUNCATE

TRUNCATE TABLE student;

SELECT * FROM student;

-- Practice Question

-- a. change the name of column "name" to "full_name".

ALTER TABLE student
CHANGE COLUMN name full_name VARCHAR(50);

-- b. delete all the students who scored marks less than 80.

DELETE FROM student WHERE marks<80; 

-- c. delete the column for grades.

SELECT * FROM student;

ALTER TABLE student
DROP COLUMN grade;


-- Sub Quries
-- there are three ways to write sub qureis
-- SELECT, From, where

SELECT AVG(marks) FROM student;

SELECT full_name, marks
FROM student
WHERE marks > 81.1000;

-- combined query

SELECT full_name, marks
FROM student
WHERE marks > (SELECT AVG(marks) FROM student);


-- find all the names of all students with even roll number.

-- Step 01
SELECT rollno from student WHERE rollno % 2 = 0;

-- Step 02
SELECT name FROM student WHERE rollno IN (102, 104, 106, 108, 110);

-- combined 
SELECT name FROM student WHERE rollno IN (SELECT rollno from student WHERE rollno % 2 = 0);


-- VIEWS in MYSQL

CREATE VIEW view1 AS
SELECT rollno, full_name, marks FROM student;

SELECT * FROM view1 WHERE marks > 90;

DROP VIEW view1;




