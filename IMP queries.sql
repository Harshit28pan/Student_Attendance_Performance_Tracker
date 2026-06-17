SELECT
    student_id,
    ROUND(
        SUM(CASE WHEN status='Present' THEN 1 ELSE 0 END) * 100 / COUNT(*),
        2
    ) AS attendance_percentage
FROM Attendance
GROUP BY student_id;

SELECT
    s.student_name,
    e.exam_name,
    r.marks_obtained,
    r.grade
FROM Result r
JOIN Student s
ON r.student_id = s.student_id
JOIN Exam e
ON r.exam_id = e.exam_id;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Department d
JOIN Student s
ON d.department_id = s.department_id
GROUP BY d.department_name;

SELECT
    c.course_name,
    COUNT(e.student_id) AS enrolled_students
FROM Course c
JOIN Enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_name;

SELECT
s.student_name,
d.department_name,
c.course_name,
e.exam_name,
r.marks_obtained,
r.grade
FROM Result r
INNER JOIN Student s
ON r.student_id = s.student_id
INNER JOIN Department d
ON s.department_id = d.department_id
INNER JOIN Exam e
ON r.exam_id = e.exam_id
INNER JOIN Course c
ON e.course_id = c.course_id;

SELECT
student_id,
marks_obtained
FROM Result
WHERE marks_obtained >
(
SELECT AVG(marks_obtained)
FROM Result
);

SELECT
s.student_name,
r.marks_obtained
FROM Student s
JOIN Result r
ON s.student_id = r.student_id
WHERE r.marks_obtained =
(
    SELECT MAX(marks_obtained)
    FROM Result
);

SELECT JSON_OBJECT(
    'sports','Cricket',
    'club','Coding Club',
    'certification','SQL'
) AS student_profile;

SELECT JSON_OBJECT(
'Student_Name','Rahul Sharma',
'Skill','SQL',
'Certification','Database Management',
'Club','Coding Club'
) AS Student_Profile;
use student_attendance_performance_tracker;