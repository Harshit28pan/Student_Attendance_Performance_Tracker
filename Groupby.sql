-- Determine the number of students in each department.

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Department d
JOIN Student s
ON d.department_id = s.department_id
GROUP BY d.department_name;

-- Course-wise Enrollment Count

SELECT c.course_name, COUNT(e.student_id) AS enrolled_students
FROM Course c
JOIN Enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Grade Distribution Analysis

SELECT grade, COUNT(*) AS total_students
FROM Result
GROUP BY grade;

-- Attendance Status Summary

SELECT status, COUNT(*) AS total_records
FROM Attendance
GROUP BY status;

-- Students Enrolled in Multiple Courses

SELECT student_id, COUNT(course_id) AS total_courses
FROM Enrollment
GROUP BY student_id
HAVING COUNT(course_id) > 1;

-- Courses Having More Than One Student

SELECT course_id, COUNT(student_id) AS total_students
FROM Enrollment
GROUP BY course_id
HAVING COUNT(student_id) > 1;

-- Average Marks by Grade

SELECT grade, AVG(marks_obtained) AS average_marks
FROM Result
GROUP BY grade;