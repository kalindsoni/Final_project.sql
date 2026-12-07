-- CREATE DATABASE university;

-- USE university;

-- CREATE TABLE students (
--     student_id INT AUTO_INCREMENT PRIMARY KEY,
--     firstname VARCHAR(50) NOT NULL,
--     lastname VARCHAR(50) NOT NULL,
--     email_id VARCHAR(100) NOT NULL,
--     birthdate DATE,
--     enrollmentdate DATE
-- );

-- CREATE TABLE course (
--     courseid INT AUTO_INCREMENT PRIMARY KEY,
--     coursename VARCHAR(70) NOT NULL,
--     departmentid INT,
--     credit INT
-- );

-- CREATE TABLE instructor (
--     instructorid INT AUTO_INCREMENT PRIMARY KEY,
--     instructorfirstname VARCHAR(50),
--     instructorlastname VARCHAR(50),
--     email VARCHAR(100),
--     departmentid INT
-- );

-- CREATE TABLE enrollments (
--     enrollmentid INT AUTO_INCREMENT PRIMARY KEY,
--     student_id INT,
--     courseid INT,
--     enrollmentdate DATE,
--     FOREIGN KEY (student_id) REFERENCES students(student_id),
--     FOREIGN KEY (courseid) REFERENCES course(courseid)
-- );

-- CREATE TABLE departments (
--     departmentid INT AUTO_INCREMENT PRIMARY KEY,
--     departmentname VARCHAR(100) NOT NULL
-- );

-- INSERT INTO students(firstname, lastname, email_id, birthdate, enrollmentdate)
-- VALUES
-- ("John", "Doe", "john.doe@email.com", "2000-01-15", "2022-08-01"),
-- ("Jane", "Smith", "jane.smith@email.com", "1999-05-25", "2021-08-01"),
-- ("Rahul", "Mehta", "rahul.mehta@email.com", "2001-07-12", "2023-07-15"),
-- ("Priya", "Shah", "priya.shah@email.com", "2002-11-03", "2023-08-05"),
-- ("Amit", "Verma", "amit.verma@email.com", "2000-09-21", "2024-01-10"),
-- ("Neha", "Desai", "neha.desai@email.com", "2003-02-18", "2024-08-01");

-- INSERT INTO course(coursename, departmentid, credit)
-- VALUES
-- ("Introduction to SQL", 1, 3),
-- ("Data Structures", 2, 4),
-- ("Database Management Systems", 1, 4),
-- ("Linear Algebra", 2, 3),
-- ("Calculus", 2, 4),
-- ("Operating Systems", 5, 3);

-- INSERT INTO instructor(instructorfirstname, instructorlastname, email, departmentid)
-- VALUES
-- ("alice", "johnson", "alice.johnson@email.com", 1),
-- ("Bob", "Lee", "bob.lee@univ.com", 2),
-- ("Carol", "Davis", "carol.davis@univ.com", 1),
-- ("David", "Brown", "david.brown@univ.com", 2),
-- ("Emma", "Wilson", "emma.wilson@univ.com", 3),
-- ("Frank", "Miller", "frank.miller@univ.com", 5);

-- INSERT INTO enrollments(student_id, courseid, enrollmentdate)
-- VALUES
-- (1, 3, '2022-12-01'),
-- (2, 4, '2022-12-02'),
-- (3, 2, '2023-02-02'),
-- (4, 1, '2024-04-03'),
-- (5, 6, '2025-11-05'),
-- (6, 5, '2026-04-06');

-- INSERT INTO departments(departmentname)
-- VALUES
-- ("science"),
-- ("sports"),
-- ("mathematics"),
-- ("library"),
-- ("management"),
-- ("Chemistry");

-- 1.CURD OPERATION
-- INSERT INTO students(firstname, lastname, email_id, birthdate, enrollmentdate)
-- VALUES
-- ("test", "student", "test.student@email.com", "2001-09-04", "2023-01-08");

-- INSERT INTO course(coursename, departmentid, credit)
-- VALUES
-- ("Microeconomics", 7, 4);

-- INSERT INTO instructor(instructorfirstname, instructorlastname, email, departmentid)
-- VALUES
-- ("George", "Hall", "george.hall@univ.com", 7);

-- INSERT INTO enrollments(student_id, courseid, enrollmentdate)
-- VALUES
-- (7, 2, "2025-12-05");

-- INSERT INTO departments(departmentname) 
-- VALUES 
-- ("Economics");

-- ---------- READ ----------
-- SELECT * FROM students;
-- SELECT * FROM course;
-- SELECT * FROM instructor;
-- SELECT * FROM enrollments;
-- SELECT * FROM departments;

-- ---------- UPDATE ----------
-- UPDATE students SET email_id = "test.s@email.com" WHERE student_id = 7;

-- UPDATE course SET coursename = "politics" WHERE courseid = 7;

-- UPDATE instructor SET instructorfirstname = "Rahul" WHERE instructorid = 7;

-- UPDATE enrollments SET enrollmentdate = "2026-07-23" WHERE enrollmentid = 7;

-- UPDATE departments SET departmentname = "music" WHERE departmentid = 7;

-- ---------- DELETE ----------
-- DELETE FROM enrollments WHERE student_id = 7;

-- DELETE FROM students WHERE student_id = 7;

-- DELETE FROM course WHERE courseid = 7;

-- DELETE FROM instructor WHERE instructorid = 7;

-- DELETE FROM enrollments WHERE enrollmentid = 7;

-- DELETE FROM departments WHERE departmentid = 7;

-- --------------------------------------------------

-- SELECT * FROM students WHERE YEAR(enrollmentdate) > 2022;

-- SELECT c.courseid, c.coursename, c.credit FROM course c JOIN departments d ON c.departmentid = d.departmentid WHERE d.departmentname = "mathematics" LIMIT 5;

-- SELECT c.courseid, c.coursename, COUNT(e.student_id) AS total_student FROM course c JOIN enrollments e ON c.courseid = e.courseid GROUP BY c.courseid, c.coursename HAVING COUNT(e.student_id) > 5;

-- SELECT s.student_id, s.firstname, s.lastname
-- FROM students s
-- JOIN enrollments e ON s.student_id = e.student_id
-- JOIN course c      ON e.courseid   = c.courseid
-- WHERE c.coursename IN ('Introduction to SQL', 'Data Structures')
-- GROUP BY s.student_id, s.firstname, s.lastname
-- HAVING COUNT(c.coursename) = 2;

-- SELECT DISTINCT s.student_id, s.firstname, s.lastname
-- FROM students s
-- JOIN enrollments e ON s.student_id = e.student_id
-- JOIN course c      ON e.courseid   = c.courseid
-- WHERE c.coursename IN ('Introduction to SQL', 'Data Structures');

-- SELECT AVG(credit) AS avgofcredit FROM course;

-- ALTER TABLE instructor ADD COLUMN salary DECIMAL(10,2);

-- UPDATE instructor SET salary = 75000 WHERE instructorid = 1;
-- UPDATE instructor SET salary = 68000 WHERE instructorid = 2;
-- UPDATE instructor SET salary = 82000 WHERE instructorid = 3;
-- UPDATE instructor SET salary = 65000 WHERE instructorid = 4;
-- UPDATE instructor SET salary = 70000 WHERE instructorid = 5;
-- UPDATE instructor SET salary = 72000 WHERE instructorid = 6;

-- UPDATE departments SET departmentname = 'Computer Science' WHERE departmentid = 1;

-- SELECT MAX(salary) AS max_salary FROM instructor WHERE departmentid = 1;

-- SELECT d.departmentid, d.departmentname, COUNT(e.student_id) AS total_students
-- FROM departments d
-- LEFT JOIN course c      ON d.departmentid = c.departmentid
-- LEFT JOIN enrollments e ON c.courseid     = e.courseid
-- GROUP BY d.departmentid, d.departmentname;

-- SELECT s.student_id, s.firstname, s.lastname, c.coursename FROM students s
-- INNER JOIN enrollments e ON s.student_id = e.student_id
-- INNER JOIN course c ON e.courseid = c.courseid;

-- SELECT s.student_id, s.firstname, s.lastname, c.coursename
-- FROM students s
-- LEFT JOIN enrollments e ON s.student_id = e.student_id
-- LEFT JOIN course c      ON e.courseid   = c.courseid;

-- SELECT s.student_id, s.firstname, s.lastname
-- FROM students s
-- JOIN enrollments e ON s.student_id = e.student_id
-- WHERE e.courseid IN (
--     SELECT courseid
--     FROM enrollments
--     GROUP BY courseid
--     HAVING COUNT(student_id) > 10
-- );

-- SELECT student_id, firstname, lastname, YEAR(enrollmentdate) AS enrollment_year
-- FROM students;

-- SELECT instructorid,
-- 	CONCAT(instructorfirstname, ' ', instructorlastname) AS instructorfullname 
-- FROM instructor;

-- SELECT enrollmentid,
--        courseid,
--        enrollmentdate,
--        COUNT(student_id) OVER (ORDER BY enrollmentdate, enrollmentid) AS running_total
-- FROM enrollments;

-- SELECT student_id,
--        firstname,
--        lastname,
--        enrollmentdate,
--        CASE
--            WHEN enrollmentdate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
--            ELSE 'Junior'
--        END AS student_label
-- FROM students;

