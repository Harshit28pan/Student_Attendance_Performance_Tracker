-- Display each student along with their department.

SELECT s.student_id, s.student_name, d.department_name
FROM Student s
INNER JOIN Department d
ON s.department_id = d.department_id;

-- Faculty and Course Report

SELECT f.faculty_name, c.course_name, c.credits
FROM Faculty f
INNER JOIN Course c
ON f.faculty_id = c.faculty_id;

-- Display students and the courses in which they are enrolled.

SELECT s.student_name, c.course_name, e.semester
FROM Enrollment e
INNER JOIN Student s
ON e.student_id = s.student_id
INNER JOIN Course c
ON e.course_id = c.course_id;

-- Display attendance details along with student and course information.

SELECT s.student_name, c.course_name, a.attendance_date, a.status
FROM Attendance a
INNER JOIN Student s
ON a.student_id = s.student_id
INNER JOIN Course c
ON a.course_id = c.course_id;

-- Display exams along with the corresponding course.

SELECT e.exam_name, e.exam_date, c.course_name
FROM Exam e
INNER JOIN Course c
ON e.course_id = c.course_id;

-- Student Performance Report


SELECT s.student_name, e.exam_name, r.marks_obtained, r.grade
FROM Result r
INNER JOIN Student s
ON r.student_id = s.student_id
INNER JOIN Exam e
ON r.exam_id = e.exam_id;

-- Complete Academic Report
-- Generate a complete academic report showing student, department, course, exam, marks, and grade.

SELECT s.student_name, d.department_name, c.course_name, e.exam_name, r.marks_obtained, r.grade
FROM Result r
INNER JOIN Student s
ON r.student_id = s.student_id
INNER JOIN Department d
ON s.department_id = d.department_id
INNER JOIN Exam e
ON r.exam_id = e.exam_id
INNER JOIN Course c
ON e.course_id = c.course_id;

-- Identify courses that do not have a faculty assigned.

SELECT
c.course_name,
f.faculty_name
FROM Course c
LEFT JOIN Faculty f
ON c.faculty_id = f.faculty_id;

-- Attendance Records Even If Student Details Are Missing.

SELECT s.student_name, a.attendance_date, a.status
FROM Student s
RIGHT JOIN Attendance a
ON s.student_id = a.student_id;