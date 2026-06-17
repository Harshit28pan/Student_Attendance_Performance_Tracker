-- Total Number of Students

SELECT
COUNT(*) AS Total_Students
FROM Student;

-- Average Marks Scored by Students

SELECT
AVG(marks_obtained) AS Average_Marks
FROM Result;

-- Highest and Lowest Marks

SELECT
MAX(marks_obtained) AS Highest_Marks,
MIN(marks_obtained) AS Lowest_Marks
FROM Result;

-- Total Number of Attendance Records

SELECT
COUNT(*) AS Total_Attendance_Records
FROM Attendance;

-- Total Marks Obtained by All Students

SELECT
SUM(marks_obtained) AS Total_Marks
FROM Result;