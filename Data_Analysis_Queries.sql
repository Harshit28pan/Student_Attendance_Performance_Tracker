-- Top 5 Students by Performance

SELECT s.student_name, SUM(r.marks_obtained) AS total_marks
FROM Student s
JOIN Result r ON s.student_id = r.student_id
GROUP BY s.student_id
ORDER BY total_marks DESC
LIMIT 5;

-- Department-wise Average Performance

SELECT d.department_name, AVG(r.marks_obtained) AS avg_marks
FROM Department d
JOIN Student s ON d.department_id = s.department_id
JOIN Result r ON s.student_id = r.student_id
GROUP BY d.department_name;

-- Course Popularity vs Performance

SELECT c.course_name, COUNT(e.student_id) AS enrollments,
AVG(r.marks_obtained) AS avg_score
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
JOIN Exam ex ON c.course_id = ex.course_id
JOIN Result r ON ex.exam_id = r.exam_id
GROUP BY c.course_name;

-- Attendance Impact on Performance

SELECT s.student_name,
COUNT(CASE WHEN a.status = 'Present' THEN 1 END) AS present_days,
AVG(r.marks_obtained) AS avg_marks
FROM Student s
JOIN Attendance a ON s.student_id = a.student_id
JOIN Result r ON s.student_id = r.student_id
GROUP BY s.student_id;

-- Pass vs Fail Analysis

SELECT 
CASE 
   WHEN marks_obtained >= 40 THEN 'PASS'
   ELSE 'FAIL'
   END AS result_status,
COUNT(*) AS total_students
FROM Result
GROUP BY result_status;

-- Student Report Card View

SELECT s.student_name, c.course_name, r.marks_obtained, r.grade
FROM Student s
JOIN Result r ON s.student_id = r.student_id
JOIN Exam e ON r.exam_id = e.exam_id
JOIN Course c ON e.course_id = c.course_id;