-- Query Statement

-- three tables: student, courses, and course_student.
-- sample data into all three tables.
-- a separate cnic table.
-- sample CNIC data into the cnic table.
-- find out which courses each student is enrolled in, along with their CNIC.
-- UPDATE and DELETE operations on the data.


USE college;

SHOW TABLES;


CREATE TABLE student(
    std_id INT PRIMARY KEY,
    std_name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE course(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credit_hrs INT
);

CREATE TABLE course_student(
    std_id INT,
    c_id INT,
    PRIMARY KEY(std_id, c_id),
    FOREIGN KEY(std_id) REFERENCES student(std_id),
    FOREIGN KEY(c_id) REFERENCES course(course_id)
);

ALTER TABLE course_student
DROP CONSTRAINT course_student_ibfk_1,
DROP CONSTRAINT course_student_ibfk_2;

ALTER TABLE course_student
ADD CONSTRAINT fk_student
FOREIGN KEY (std_id) REFERENCES student(std_id)
ON DELETE CASCADE
ON UPDATE CASCADE,

ADD CONSTRAINT fk_course
FOREIGN KEY (c_id) REFERENCES course(course_id)
ON UPDATE CASCADE
ON DELETE CASCADE;

SHOW CREATE TABLE student_cnic;

CREATE TABLE student_cnic(
    id INT PRIMARY KEY,
    cnic_num VARCHAR(20),
    std_id INT UNIQUE,
    FOREIGN KEY(std_id) REFERENCES student(std_id)
);

ALTER TABLE student_cnic
DROP CONSTRAINT fk_student_cnic;

ALTER TABLE student_cnic
ADD CONSTRAINT fk_student_cnic
FOREIGN KEY (std_id) REFERENCES student(std_id)
ON UPDATE CASCADE
ON DELETE CASCADE;

INSERT INTO student (std_id, std_name, email)
VALUES
(1, 'Ali', 'ali@gmail.com'),
(2, 'Ahmed', 'ahmed@gmail.com'),
(3, 'Jawad', 'jawad@gmail.com'),
(4, 'Usman', 'usman@gmail.com'),
(5, 'Waleed', 'waleed@gmail.com');

INSERT INTO course (course_id, course_name, credit_hrs)
VALUES
(101, 'Database Systems', 3),
(102, 'Programming', 4),
(103, 'Web Development', 3),
(104, 'Computer Networks', 3);

INSERT INTO course_student (std_id, c_id)
VALUES
(1, 101),
(1, 102),
(1, 103),
(2, 101),
(2, 104),
(3, 102),
(3, 103),
(4, 101),
(5, 104);

INSERT INTO student_cnic (id, cnic_num, std_id)
VALUES
(1, '3520212345671', 1),
(2, '3520212345672', 2),
(3, '3520212345673', 3),
(4, '3520212345674', 4),
(5, '3520212345675', 5);

SELECT * FROM student;
SELECT * FROM course;
SELECT * FROM course_student;
SELECT * FROM student_cnic;

SELECT student.std_name, course.course_name, student_cnic.cnic_num 
FROM student
INNER JOIN course_student
ON student.std_id = course_student.std_id
INNER JOIN course
ON course_student.c_id = course.course_id
INNER JOIN student_cnic
ON student.std_id = student_cnic.std_id;

UPDATE student
SET email = "mahmed@gmail.com"
WHERE std_id = 2;

DELETE FROM student
WHERE std_id = 4;






















































































































































































