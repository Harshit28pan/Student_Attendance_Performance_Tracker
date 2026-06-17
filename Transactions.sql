-- Safe Student Enrollment Transaction

START TRANSACTION;

INSERT INTO Enrollment(student_id, course_id, semester)
VALUES (1, 1, 'Sem-1');

COMMIT;

-- Savepoint 

START TRANSACTION;

INSERT INTO Result (student_id, exam_id, marks_obtained, grade)
VALUES (1, 1, 85, 'B');

SAVEPOINT sp1;

INSERT INTO Result (student_id, exam_id, marks_obtained, grade)
VALUES (2, 1, 95, 'A');

ROLLBACK TO sp1;

COMMIT;

-- Attendance Safe Update

DELIMITER //
CREATE PROCEDURE SafeAttendanceUpdate(
    IN p_student_id INT,
    IN p_course_id INT,
    IN p_date DATE,
    IN p_status VARCHAR(10)
)
BEGIN
    DECLARE student_count INT;
    
    START TRANSACTION;

    SELECT COUNT(*) INTO student_count
    FROM Student
    WHERE student_id = p_student_id;

    IF student_count > 0 THEN

        UPDATE Attendance
        SET status = p_status
        WHERE student_id = p_student_id
        AND course_id = p_course_id
        AND attendance_date = p_date;

        COMMIT;
    ELSE
        ROLLBACK;
    END IF;

END //
DELIMITER ;

