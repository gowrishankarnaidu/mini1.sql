CREATE TABLE student(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(50),
    department  varchar(50),
    city VARCHAR(50),
    marks INT,
    admission_date VARCHAR(50)
);
DESC student;
SHOW TABLES;
CREATE TABLE teachers(
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(50),
    teacher_subject VARCHAR(50),
    teacher_salary INT,
    teacher_department VARCHAR(50)
);
CREATE TABLE students(
    stu_id INT PRIMARY KEY,
    stu_name VARCHAR(50),
    age INT,
    dep VARCHAR(50),
    city VARCHAR(50)

);
INSERT INTO students VALUES(101,'Arun',21,'CSE','Hyderabad');

INSERT INTO students VALUES
(102,'Bharath',22,'ECE','Bangalore'),
(103,'Charan',20,'IT','Chennai'),
(104,'Deepak',23,'CSE','Hyderabad'),
(105,'Ajay',21,'ECE','Mumbai'),
(106,'Kiran',22,'IT','Bangalore');

INSERT INTO students
VALUES(107,'Rahul',24,'CSE','Delhi');

INSERT INTO students VALUES
(108,'Anil',20,'MECH','Chennai'),
(109,'Suresh',23,'EEE','Mumbai'),
(110,'Varun',21,'CSE','Hyderabad');

SELECT * FROM students;
select stu_name from students;
ALTER TABLE students ADD COLUMN marks INT;
SELECT stu_name,marks from students;
select stu_id,stu_name,dep from students;
SELECT DISTINCT dep from students;
SELECT DISTINCT city from students;
SELECT DISTINCT city,dep from students;
SELECT stu_name AS Name from students;

