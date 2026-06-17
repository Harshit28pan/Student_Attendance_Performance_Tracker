-- AddStudent Procedure
DELIMITER //
CREATE PROCEDURE AddStudent(
    IN p_student_name VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_gender VARCHAR(10),
    IN p_department_id INT
)
BEGIN
    INSERT INTO Student (
        student_name, email, gender, department_id
    )
    VALUES (
        p_student_name, p_email, p_gender, p_department_id
    );
END //
DELIMITER ;

CALL AddStudent('Rahul Sharma','rahul56@gmail.com','Male',1);  

-- Insert marks and automatically generate grade.

DELIMITER //
CREATE PROCEDURE InsertResult(
    IN p_student_id INT,
    IN p_exam_id INT,
    IN p_marks_obtained INT
)
BEGIN
    DECLARE v_grade VARCHAR(2);
    IF p_marks_obtained >= 90 THEN
        SET v_grade = 'A';
    ELSEIF p_marks_obtained >= 75 THEN
        SET v_grade = 'B';
    ELSEIF p_marks_obtained >= 60 THEN
        SET v_grade = 'C';
    ELSEIF p_marks_obtained >= 40 THEN
        SET v_grade = 'D';
    ELSE
        SET v_grade = 'F';
    END IF;
     INSERT INTO Result (
        student_id, exam_id, marks_obtained, grade
    )
    VALUES (
        p_student_id, p_exam_id, p_marks_obtained, v_grade
    );

END //
DELIMITER ;

CALL InsertResult(1, 1,88 );

-- Get Student Performance Report.

DELIMITER //
CREATE PROCEDURE GetStudentPerformance(
    IN p_student_id INT
)
BEGIN
    SELECT 
        s.student_name,
        c.course_name,
        e.exam_name,
        r.marks_obtained,
        r.grade
    FROM Student s
    JOIN Result r ON s.student_id = r.student_id
    JOIN Exam e ON r.exam_id = e.exam_id
    JOIN Course c ON e.course_id = c.course_id
    WHERE s.student_id = p_student_id;
END //
DELIMITER ;

CALL GetStudentPerformance(1);

-- Insert attendance records.

DELIMITER //
CREATE PROCEDURE MarkAttendance(
    IN p_student_id INT,
    IN p_course_id INT,
    IN p_attendance_date DATE,
    IN p_status VARCHAR(10)
)
BEGIN
    INSERT INTO Attendance (
        student_id, course_id, attendance_date, status
    )
    VALUES (
        p_student_id, p_course_id, p_attendance_date, p_status
    );
END //
DELIMITER ;

CALL MarkAttendance(
    1,
    1,
    '2026-06-15',
    'Present'
);

-- Show number of students enrolled in a course.

DELIMITER //
CREATE PROCEDURE GetCourseEnrollment(
    IN p_course_id INT
)
BEGIN
    SELECT 
        c.course_name,
        COUNT(e.student_id) AS total_students
    FROM Course c
    JOIN Enrollment e ON c.course_id = e.course_id
    WHERE c.course_id = p_course_id
    GROUP BY c.course_name;
END //
DELIMITER ;

CALL GetCourseEnrollment(1);