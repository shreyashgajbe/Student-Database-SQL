CREATE DATABASE student_db;
USE student_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    branch VARCHAR(50),
    cgpa DECIMAL(3, 2)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(101, 'Shreyash Gajbe', 'Electronics Engineering', 8.20),
(102, 'Aarav Sharma', 'Computer Science', 8.65),
(103, 'Priya Verma', 'Information Technology', 7.90);

INSERT INTO courses VALUES
(501, 'Database Management Systems', 4),
(502, 'Data Structures and Algorithms', 4);

INSERT INTO enrollments VALUES
(1, 101, 501, 'A'),
(2, 101, 502, 'A'),
(3, 102, 501, 'O');

-- Query 1: Fetch student names with their enrolled courses and grades
SELECT s.full_name, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Query 2: Count students enrolled per course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Query 3: Filter high-performing students (CGPA > 8.0)
SELECT full_name, branch, cgpa
FROM students
WHERE cgpa > 8.00
ORDER BY cgpa DESC;
