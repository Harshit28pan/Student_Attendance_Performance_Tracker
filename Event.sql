-- DAILY ATTENDANCE CHECK EVENT

USE student_attendance_performance_tracker;

SET GLOBAL event_scheduler = ON;

DROP EVENT IF EXISTS daily_attendance_check;

CREATE EVENT daily_attendance_check
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
INSERT INTO Alert_Log
(
    student_id,
    alert_message
)
SELECT
    student_id,
    'Attendance Warning: Multiple absences detected'
FROM Attendance
WHERE status = 'Absent'
GROUP BY student_id
HAVING COUNT(*) >= 3;


-- TESTING EVENT 

DROP EVENT IF EXISTS test_event;

CREATE EVENT test_event
ON SCHEDULE EVERY 1 MINUTE
DO
INSERT INTO Alert_Log
(
    student_id,
    alert_message
)
VALUES
(
    1,
    'Event Scheduler Test'
);

SHOW Events; 

SELECT *
FROM Alert_Log
ORDER BY alert_id DESC;




