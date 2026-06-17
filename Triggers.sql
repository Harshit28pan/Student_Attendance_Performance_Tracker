-- Automatically assigns grade when marks are inserted into Result table.

DELIMITER //
CREATE TRIGGER trg_auto_grade
BEFORE INSERT ON Result
FOR EACH ROW
BEGIN
    IF NEW.marks_obtained >= 90 THEN
        SET NEW.grade = 'A';
    ELSEIF NEW.marks_obtained >= 75 THEN
        SET NEW.grade = 'B';
    ELSEIF NEW.marks_obtained >= 60 THEN
        SET NEW.grade = 'C';
    ELSEIF NEW.marks_obtained >= 40 THEN
        SET NEW.grade = 'D';
    ELSE
        SET NEW.grade = 'F';
    END IF;
END //
DELIMITER ;

INSERT INTO Result (
    student_id,
    exam_id,
    marks_obtained
)
VALUES (1,1,92 );

select * from result where student_id = 1;

-- Automatically insert alert if attendance is marked as ABSENT.

DELIMITER //
CREATE TRIGGER trg_attendance_alert
AFTER INSERT ON Attendance
FOR EACH ROW
BEGIN
    IF NEW.status = 'Absent' THEN
        INSERT INTO Alert_Log (student_id, alert_message, created_at)
        VALUES (
            NEW.student_id,
            'Low Attendance Alert: Student marked absent',
            NOW()
        );
    END IF;
END //
DELIMITER ;

-- Low Attendance Warning

DELIMITER //
CREATE TRIGGER trg_low_attendance_warning
AFTER INSERT ON Attendance
FOR EACH ROW
BEGIN
    DECLARE abs_count INT;
	SELECT COUNT(*) INTO abs_count
    FROM Attendance
    WHERE student_id = NEW.student_id
    AND status = 'Absent';

    IF abs_count >= 5 THEN
        INSERT INTO Alert_Log (student_id, alert_message, created_at)
        VALUES (
            NEW.student_id,
            'Critical Alert: Student has high absence count',
            NOW()
        );
    END IF;
END //
DELIMITER ;

-- Ensures marks are always between 0 and 100.

DELIMITER //
CREATE TRIGGER trg_validate_marks
BEFORE INSERT ON Result
FOR EACH ROW
BEGIN
    IF NEW.marks_obtained < 0 OR NEW.marks_obtained > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid marks! Must be between 0 and 100.';
    END IF;
END //

DELIMITER ;