-- FOR UPDATE LOCK

-- RESULT LOCK

USE student_attendance_performance_tracker;

START TRANSACTION;
SELECT *
FROM Result
WHERE result_id = 2
FOR UPDATE;

SELECT CONNECTION_ID();
SELECT @@autocommit;
SET autocommit = 0;

commit;

-- ATTENDANCE LOCK

START TRANSACTION;

SELECT *
FROM Attendance
WHERE student_id = 56
FOR UPDATE;

commit;

-- SHARED LOCK

START TRANSACTION;

SELECT *
FROM Result
WHERE student_id = 1
LOCK IN SHARE MODE;

SELECT *
FROM Result
WHERE student_id = 1;

UPDATE Result
SET marks_obtained = 90
WHERE student_id = 1; 

COMMIT;

