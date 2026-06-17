-- DATA INSERTION IN DEPARTMENT TABLE

INSERT INTO Department (department_name)
VALUES
('Computer Science'),
('Information Technology'),
('Electronics'),
('Mechanical'),
('Civil'),
('Electrical'),
('Data Science'),
('Artificial Intelligence'),
('Business Administration'),
('Commerce');

-- DATA INSERTION IN STUDENT TABLE

INSERT INTO Student
(student_name, email, gender, department_id)
VALUES
('Harshit Pandey', 'harshit@gmail.com', 'Male', 1),
('Rahul Sharma', 'rahul@gmail.com', 'Male', 1),
('Priya Verma', 'priya@gmail.com', 'Female', 2),
('Anjali Singh', 'anjali@gmail.com', 'Female', 3),
('Amit Patel', 'amit@gmail.com', 'Male', 4),
('Sneha Gupta', 'sneha@gmail.com', 'Female', 5),
('Rohit Mehta', 'rohit@gmail.com', 'Male', 6),
('Neha Jain', 'neha@gmail.com', 'Female', 7),
('Karan Kapoor', 'karan@gmail.com', 'Male', 8),
('Pooja Shah', 'pooja@gmail.com', 'Female', 9);

-- DATA INSERTION IN FACULTY TABLE

INSERT INTO Faculty
(faculty_name, email, department_id)
VALUES
('Dr. Rajesh Kumar', 'rajesh@college.edu', 1),
('Dr. Meena Sharma', 'meena@college.edu', 2),
('Dr. Vikram Singh', 'vikram@college.edu', 3),
('Dr. Anil Gupta', 'anil@college.edu', 4),
('Dr. Kavita Joshi', 'kavita@college.edu', 5),
('Dr. Rakesh Jain', 'rakesh@college.edu', 6),
('Dr. Sunita Verma', 'sunita@college.edu', 7),
('Dr. Mohan Patel', 'mohan@college.edu', 8),
('Dr. Deepak Shah', 'deepak@college.edu', 9),
('Dr. Priyanka Rao', 'priyanka@college.edu', 10);

-- DATA INSERTION IN COURSE TABLE

INSERT INTO Course
(course_name, credits, faculty_id)
VALUES
('Database Management System', 4, 1),
('Python Programming', 3, 2),
('Data Structures', 4, 3),
('Operating Systems', 4, 4),
('Computer Networks', 3, 5),
('Machine Learning', 4, 6),
('Artificial Intelligence', 4, 7),
('Business Analytics', 3, 8),
('Financial Accounting', 3, 9),
('Web Development', 4, 10);

-- DATA INSERTION IN ENROLLMENT TABLE

INSERT INTO Enrollment
(student_id, course_id, semester)
VALUES
(1,1,'Semester 1'),
(1,2,'Semester 1'),
(2,1,'Semester 1'),
(2,3,'Semester 1'),
(3,2,'Semester 2'),
(3,4,'Semester 2'),
(4,3,'Semester 2'),
(4,5,'Semester 2'),
(5,4,'Semester 3'),
(5,6,'Semester 3'),
(6,5,'Semester 3'),
(6,7,'Semester 3'),
(7,6,'Semester 4'),
(7,8,'Semester 4'),
(8,7,'Semester 4'),
(8,9,'Semester 4'),
(9,8,'Semester 5'),
(9,10,'Semester 5'),
(10,9,'Semester 5'),
(10,10,'Semester 5');

-- DATA INSERTION IN ATTENDANCE TABLE

INSERT INTO Attendance
(student_id, course_id, attendance_date, status)
VALUES
(1,1,'2025-07-01','Present'),
(1,1,'2025-07-02','Present'),
(2,1,'2025-07-01','Present'),
(2,1,'2025-07-02','Absent'),
(3,2,'2025-07-01','Present'),
(3,2,'2025-07-02','Present'),
(4,3,'2025-07-01','Absent'),
(4,3,'2025-07-02','Present'),
(5,4,'2025-07-01','Present'),
(5,4,'2025-07-02','Absent'),
(6,5,'2025-07-01','Present'),
(6,5,'2025-07-02','Present'),
(7,6,'2025-07-01','Absent'),
(7,6,'2025-07-02','Present'),
(8,7,'2025-07-01','Present'),
(8,7,'2025-07-02','Absent'),
(9,8,'2025-07-01','Present'),
(9,8,'2025-07-02','Present'),
(10,9,'2025-07-01','Present'),
(10,9,'2025-07-02','Present');

-- DATA INSERTION IN EXAM TABLE

INSERT INTO Exam
(course_id, exam_name, exam_date, max_marks)
VALUES
(1,'Mid Term','2025-08-10',100),
(1,'Final Exam','2025-10-10',100),
(2,'Mid Term','2025-08-11',100),
(2,'Final Exam','2025-10-11',100),
(3,'Mid Term','2025-08-12',100),
(3,'Final Exam','2025-10-12',100),
(4,'Mid Term','2025-08-13',100),
(5,'Mid Term','2025-08-14',100),
(6,'Mid Term','2025-08-15',100),
(7,'Mid Term','2025-08-16',100),
(8,'Mid Term','2025-08-17',100),
(9,'Mid Term','2025-08-18',100),
(10,'Mid Term','2025-08-19',100),
(5,'Final Exam','2025-10-14',100),
(6,'Final Exam','2025-10-15',100);

-- DATA INSERTION IN RESULT TABLE

INSERT INTO Result
(student_id, exam_id, marks_obtained, grade)
VALUES
(1,1,92,'A'),
(1,2,88,'B'),
(2,3,76,'C'),
(2,4,81,'B'),
(3,5,69,'D'),
(3,6,73,'C'),
(4,7,85,'B'),
(5,8,64,'D'),
(6,9,95,'A'),
(7,10,78,'C'),
(8,11,58,'F'),
(9,12,84,'B'),
(10,13,91,'A'),
(5,14,79,'C'),
(6,15,89,'B');

-- DATA INSERTION IN ALERT_LOG

INSERT INTO Alert_Log
(student_id, alert_message)
VALUES
(2,'Attendance below 75%'),
(4,'Attendance below 75%'),
(7,'Attendance below 75%'),
(8,'Performance improvement required'),
(5,'Low attendance warning');