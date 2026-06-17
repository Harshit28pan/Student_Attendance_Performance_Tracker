-- Display Students from a Specific Department

SELECT student_id, student_name, email, gender, department_id
FROM Student
WHERE department_id = 1
ORDER BY student_name;

-- Find female students from departments 1 and 2.

SELECT student_id, student_name, department_id
FROM Student
WHERE gender='Female'
AND department_id IN (1,2)
ORDER BY student_name;

-- Search students using pattern matching.

SELECT student_id, student_name, email
FROM Student
WHERE student_name LIKE '%a%';

-- Identify courses with higher academic weightage.

SELECT course_id, course_name, credits
FROM Course
WHERE credits > 3
ORDER BY credits DESC;

-- Display Exams Conducted Within a Date Range

SELECT exam_id, exam_name, exam_date, max_marks
FROM Exam
WHERE exam_date
BETWEEN '2025-07-01'
AND '2025-07-31'
ORDER BY exam_date;

-- Display Distinct Departments Having Students

SELECT DISTINCT department_id
FROM Student
LIMIT 3;