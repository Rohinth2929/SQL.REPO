INSERT INTO students VALUES
(101, 'Rohit', 21, 1),
(102, 'Arun', 22, 2),
(103, 'Kumar', 20, 1),
(104, 'Priya', 21, 3),
(105, 'Divya', 22, 2),
(106, 'Vijay', 23, NULL),
(107, 'Sanjay', 20, 4),
(108, 'Nisha', 21, NULL);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    hod VARCHAR(50)
);
INSERT INTO departments VALUES
(1, 'CSE', 'Ramesh'),
(2, 'IT', 'Suresh'),
(3, 'ECE', 'Karthik'),
(4, 'AI&DS', 'Manoj'),
(5, 'MECH', 'Prakash'),
(6, 'CIVIL', 'Rajesh');

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    dept_id INT
);

INSERT INTO courses VALUES
(201, 'Java', 1),
(202, 'Python', 1),
(203, 'Database', 2),
(204, 'Networking', 3),
(205, 'Machine Learning', 4),
(206, 'Cloud Computing', 2);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT
);


INSERT INTO enrollments VALUES
(1, 101, 201, 85),
(2, 101, 202, 90),
(3, 102, 203, 78),
(4, 103, 201, 88),
(5, 104, 204, 92),
(6, 105, 203, 75),
(7, 107, 205, 95),
(8, 102, 206, 82);


CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(50),
    dept_id INT
);

INSERT INTO teachers VALUES
(301, 'John', 1),
(302, 'David', 2),
(303, 'Mohan', 3),
(304, 'Sathish', 4),
(305, 'Ravi', 5);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    salary INT
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    salary INT
);

INSERT INTO employees VALUES
(101, 'Arun',  NULL, 80000),
(102, 'Bala',  101, 60000),
(103, 'Charan',101, 55000),
(104, 'Deepa', 102, 45000),
(105, 'Elan',  102, 40000),
(106, 'Farah', 103, 50000);


select 
e1.emp_name as employee_name,
e2.emp_name as manager_name
from employees e1
 left join employees e2
 on e1.manager_id=e2.emp_id
 