CREATE DATABASE clg_db;
USE clg_db;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL);
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    dob DATE,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id));
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    department_id INT,
    credits INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),
    CHECK (credits > 0));
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id));
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),
    CHECK (marks_obtained BETWEEN 0 AND 100));
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mechanical'),
(3,'Electrical'),
(4,'Civil'),
(5,'Electronics');
INSERT INTO Students VALUES
(1,'Om','om@gmail.com','Male','2002-01-10',1),
(2,'Resham','resham@gmail.com','Female','2002-03-15',1),
(3,'Ashish','ashish@gmail.com','Male','2001-06-20',2),
(4,'Vaishnavi','vaishnavi@gmail.com','Female','2002-07-25',3),
(5,'Amol','amol@gmail.com','Male','2001-09-18',4),
(6,'Anna','anna@gmail.com','Female','2002-11-05',5),
(7,'Akram','akram@gmail.com','Male','2001-12-30',2),
(8,'Alisha','alisha@gmail.com','Female','2002-02-14',3),
(9,'Sajid','sajid@gmail.com','Male','2001-05-22',4),
(10,'Rajeshri','rajeshri@gmail.com','Female','2002-08-08',5);
INSERT INTO Courses VALUES
(1,'DBMS',1,4),
(2,'OS',1,4),
(3,'Thermodynamics',2,3),
(4,'Machines',2,3),
(5,'Circuits',3,4),
(6,'Power Systems',3,3),
(7,'Structures',4,4),
(8,'VLSI',5,4);
INSERT INTO Enrollments VALUES
(1,1,1,'2024-01-01'),
(2,1,2,'2024-01-02'),
(3,2,1,'2024-01-03'),
(4,3,3,'2024-01-04'),
(5,3,4,'2024-01-05'),
(6,4,5,'2024-01-06'),
(7,5,7,'2024-01-07'),
(8,6,8,'2024-01-08'),
(9,7,3,'2024-01-09'),
(10,8,5,'2024-01-10'),
(11,9,7,'2024-01-11'),
(12,10,8,'2024-01-12'),
(13,2,2,'2024-01-13'),
(14,4,6,'2024-01-14'),
(15,6,6,'2024-01-15');
INSERT INTO Marks VALUES
(1,1,1,85),
(2,1,2,78),
(3,2,1,90),
(4,3,3,72),
(5,3,4,88),
(6,4,5,80),
(7,5,7,65),
(8,6,8,92),
(9,7,3,70),
(10,8,5,75),
(11,9,7,82),
(12,10,8,95),
(13,2,2,76),
(14,4,6,69),
(15,6,6,88);
SELECT * FROM Students;
SELECT * FROM Students WHERE department_id = 1;
SELECT c.course_name, d.department_name
FROM Courses c
JOIN Departments d
ON c.department_id = d.department_id;
SELECT student_id
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id) > 1;
SELECT DISTINCT s.name
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.marks_obtained > 75;
SELECT s.name, c.course_name, m.marks_obtained
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Courses c ON m.course_id = c.course_id;
SELECT s.name
FROM Students s
LEFT JOIN Marks m
ON s.student_id = m.student_id
WHERE m.mark_id IS NULL;
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM Departments d
LEFT JOIN Students s
ON d.department_id = s.department_id
GROUP BY d.department_name;
SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
FROM Courses c
JOIN Marks m
ON c.course_id = m.course_id
GROUP BY c.course_name;