-- Create Table with JSON Column

CREATE TABLE Student_Profile_JSON (
    profile_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    profile_data JSON,
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- Insert JSON Objects

INSERT INTO Student_Profile_JSON (student_id, profile_data)
VALUES
(1, '{
    "sports": "Cricket",
    "club": "Coding Club",
    "certification": "Python",
    "hobby": "Reading"
}'),

(2, '{
    "sports": "Football",
    "club": "Music Club",
    "certification": "Java",
    "hobby": "Traveling"
}'),

(3, '{
    "sports": "Badminton",
    "club": "AI Club",
    "certification": "SQL",
    "hobby": "Chess"
}');

-- Extract JSON Data using JSON_EXTRACT

-- Get Sports of Students

SELECT 
    student_id,
    JSON_EXTRACT(profile_data, '$.sports') AS sports
FROM Student_Profile_JSON;

-- Get Club Information

SELECT 
    student_id,
    JSON_EXTRACT(profile_data, '$.club') AS club
FROM Student_Profile_JSON;

-- Get Certification

SELECT 
    student_id,
    JSON_EXTRACT(profile_data, '$.certification') AS certification
FROM Student_Profile_JSON;

-- Get Hobby

SELECT 
    student_id,
    JSON_EXTRACT(profile_data, '$.hobby') AS hobby
FROM Student_Profile_JSON;

-- Extract Multiple Fields Together

SELECT 
    student_id,
    JSON_EXTRACT(profile_data, '$.sports') AS sports,
    JSON_EXTRACT(profile_data, '$.club') AS club,
    JSON_EXTRACT(profile_data, '$.certification') AS certification,
    JSON_EXTRACT(profile_data, '$.hobby') AS hobby
FROM Student_Profile_JSON;