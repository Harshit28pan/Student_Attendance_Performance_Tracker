-- Create Roles

CREATE ROLE 'admin_role';
CREATE ROLE 'teacher_role';
CREATE ROLE 'student_role';

-- Grant Permissions to Roles

GRANT ALL PRIVILEGES 
ON student_attendance_performance_tracker.* 
TO 'admin_role';

-- Teacher Role 

GRANT SELECT, INSERT, UPDATE , DELETE
ON student_attendance_performance_tracker.Student
TO 'teacher_role';

GRANT SELECT, INSERT, UPDATE ,DELETE
ON student_attendance_performance_tracker.Result
TO 'teacher_role';

GRANT SELECT, INSERT , DELETE
ON student_attendance_performance_tracker.Attendance
TO 'teacher_role';

-- Student Role

GRANT SELECT 
ON student_attendance_performance_tracker.Student
TO 'student_role';

GRANT SELECT 
ON student_attendance_performance_tracker.Result
TO 'student_role';

GRANT SELECT 
ON student_attendance_performance_tracker.Attendance
TO 'student_role';

-- Create Users & Assign Roles

CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'admin123';
CREATE USER 'teacher_user'@'localhost' IDENTIFIED BY 'teacher123';
CREATE USER 'student_user'@'localhost' IDENTIFIED BY 'student123';

-- Assign Roles to Users

GRANT 'admin_role' TO 'admin_user'@'localhost';
GRANT 'teacher_role' TO 'teacher_user'@'localhost';
GRANT 'student_role' TO 'student_user'@'localhost';

-- Activate Roles

SET DEFAULT ROLE ALL TO 'admin_user'@'localhost';
SET DEFAULT ROLE ALL TO 'teacher_user'@'localhost';
SET DEFAULT ROLE ALL TO 'student_user'@'localhost';

-- Revoke Permissions 

REVOKE DELETE 
ON student_attendance_performance_tracker.* 
FROM 'teacher_role';

-- Restrict student update access

REVOKE INSERT, UPDATE 
ON student_attendance_performance_tracker.* 
FROM 'student_role';


