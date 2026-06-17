-- Students Scoring Above Class Average

SELECT
    s.student_name,
    r.marks_obtained
FROM Student s
JOIN Result r ON s.student_id = r.student_id
WHERE r.marks_obtained >
(
    SELECT AVG(marks_obtained)
    FROM Result
);

-- Highest Scorer in the Class

SELECT
    s.student_name,
    r.marks_obtained
FROM Student s
JOIN Result r ON s.student_id = r.student_id
WHERE r.marks_obtained =
(
    SELECT MAX(marks_obtained)
    FROM Result
);

-- Lowest Scorer in the Class

SELECT
    s.student_name,
    r.marks_obtained
FROM Student s
JOIN Result r ON s.student_id = r.student_id
WHERE r.marks_obtained =
(
    SELECT MIN(marks_obtained)
    FROM Result
);

-- Course With Maximum Credits

SELECT
    course_name,
    credits
FROM Course
WHERE credits =
(
    SELECT MAX(credits)
    FROM Course
);

-- Students in Largest Department
-- Find students belonging to the department with the highest number of students.

SELECT
    s.student_name,
    d.department_name
FROM Student s
JOIN Department d ON s.department_id = d.department_id
WHERE d.department_id =
(
    SELECT department_id
    FROM Student
    GROUP BY department_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- Students Above Their Course Average

SELECT
    s.student_name,
    r.marks_obtained,
    e.course_id
FROM Student s
JOIN Result r ON s.student_id = r.student_id
JOIN Exam e ON r.exam_id = e.exam_id
WHERE r.marks_obtained >
(
    SELECT AVG(r2.marks_obtained)
    FROM Result r2
    JOIN Exam e2 ON r2.exam_id = e2.exam_id
    WHERE e2.course_id = e.course_id
);
