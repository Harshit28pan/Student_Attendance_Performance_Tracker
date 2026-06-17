-- Insert New Student

INSERT INTO Student
(student_name,email,gender,department_id)
VALUES
('Riya Sharma','riya@gmail.com','Female',2);

-- Insert New Course

INSERT INTO Course
(course_name,credits,faculty_id)
VALUES
('Cloud Computing',4,1);

INSERT INTO Student(student_name, email, gender, department_id)
VALUES ('John', 'john@gmail.com', 'Male', 1);

INSERT INTO Exam (course_id, exam_name, exam_date, max_marks)
VALUES (1, 'Midterm', '2026-06-12', 100);

INSERT INTO Result (student_id, exam_id, marks_obtained, grade)
VALUES (1, 1, 85, 'B');

--                                          UPDATE Operations

--  Update Student Email

UPDATE Student
SET email='harshit_new@gmail.com'
WHERE student_id=1;

--  Update Attendance Status

UPDATE Attendance
SET status='Present'
WHERE attendance_id=2;

--  Update Marks

UPDATE Result
SET marks_obtained=90
WHERE result_id=5;

-- Increase Credits

UPDATE Course
SET credits=credits+1
WHERE course_id=2;

-- Update All Female Students Department

SET SQL_SAFE_UPDATES = 0 ;

UPDATE Student
SET department_id=1
WHERE gender='Female';

--                                             DELETE Operations

-- Delete Alert Record

DELETE FROM Alert_Log
WHERE alert_id=1;

-- Delete Attendance Record

DELETE FROM Attendance
WHERE attendance_id=10;

-- Delete Students From Particular Department

DELETE FROM Student
WHERE department_id=10;


-- Logical Operators

-- AND

SELECT *
FROM Student
WHERE gender='Male'
AND department_id=1;

-- OR

SELECT *
FROM Student
WHERE gender='Female'
OR department_id=1;

-- NOT

SELECT *
FROM Student
WHERE NOT gender='Male';

-- BETWEEN Operator

-- Students Scoring Between 70 and 90

SELECT *
FROM Result
WHERE marks_obtained
BETWEEN 70 AND 90;

-- Exams Conducted Between Dates

SELECT *
FROM Exam
WHERE exam_date
BETWEEN '2025-08-10'
AND '2025-08-15';

-- IN Operator

-- Students From Selected Departments

SELECT *
FROM Student
WHERE department_id
IN (1,2,3);

-- Courses With Selected Faculty

SELECT *
FROM Course
WHERE faculty_id
IN (1,3,5);

-- NOT IN Operator

SELECT *
FROM Student
WHERE department_id
NOT IN (1,2);

-- LIKE Operator

-- Names Starting With H

SELECT *
FROM Student
WHERE student_name
LIKE 'H%';

-- Names Ending With A

SELECT *
FROM Student
WHERE student_name
LIKE '%a';

-- Names Containing 'sh'

SELECT *
FROM Student
WHERE student_name
LIKE '%sh%';

-- IS NULL / IS NOT NULL

SELECT *
FROM Alert_Log
WHERE alert_message IS NOT NULL;

-- Correct Attendance Record

UPDATE Attendance
SET status='Present'
WHERE student_id=2
AND attendance_date='2025-07-02'
AND status='Absent';

-- Bonus Marks for Good Performers

UPDATE Result
SET marks_obtained = marks_obtained + 5
WHERE marks_obtained BETWEEN 80 AND 90;

-- Update Course Credits

UPDATE Course
SET credits = 4
WHERE course_name LIKE '%Python%';

-- Department Transfer

UPDATE Student
SET department_id = 2
WHERE gender='Female'
AND department_id = 3;

-- Remove Warning Alerts

DELETE FROM Alert_Log
WHERE alert_message LIKE '%warning%';

-- Remove Incorrect Attendance Entry

DELETE FROM Attendance
WHERE student_id = 10
AND attendance_date='2025-07-02';