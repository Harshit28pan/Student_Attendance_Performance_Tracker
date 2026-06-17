-- Test NOT NULL Constraint

INSERT INTO Student (student_id, first_name, last_name, email)
VALUES (101, NULL, 'Sharma', 'test@mail.com');

-- Test UNIQUE Constraint

INSERT INTO Student (student_id, first_name, last_name, email)
VALUES (102, 'Amit', 'Verma', 'same@email.com');

INSERT INTO Student (student_id, first_name, last_name, email)
VALUES (103, 'Ravi', 'Kumar', 'same@email.com');


-- Test FOREIGN KEY Constraint

INSERT INTO Enrollment (enrollment_id, student_id, course_id, semester)
VALUES (1, 999, 101, 'Sem 1');


-- Test CHECK Constraint

INSERT INTO Result (result_id, student_id, marks_obtained)
VALUES (1, 1, 150);


-- Test Valid Insert

INSERT INTO Student (student_id, first_name, last_name, email)
VALUES (200, 'Rahul', 'Mehta', 'rahul@mail.com');