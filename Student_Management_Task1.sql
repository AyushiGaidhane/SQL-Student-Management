-- SQL Data Analysis Internship - Task 1
-- Project: Student Management Database
-- DBMS: MySQL (works in phpMyAdmin / XAMPP)

CREATE DATABASE IF NOT EXISTS StudentManagement;
USE StudentManagement;

-- 1. Create Students table
CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Gender CHAR(1) NOT NULL,
    Age INT NOT NULL,
    Grade VARCHAR(2) NOT NULL,
    MathScore INT NOT NULL,
    ScienceScore INT NOT NULL,
    EnglishScore INT NOT NULL
);

-- Optional: clear old sample rows before inserting (keeps this script repeatable)
DELETE FROM Students;
ALTER TABLE Students AUTO_INCREMENT = 1;

-- 2. Insert 12 sample student records
INSERT INTO Students
    (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
VALUES
    ('Aarav Sharma', 'M', 20, 'A', 92, 88, 95),
    ('Diya Patel', 'F', 19, 'A', 85, 91, 89),
    ('Rohan Verma', 'M', 21, 'B', 78, 82, 80),
    ('Ananya Deshmukh', 'F', 20, 'A', 96, 94, 92),
    ('Kabir Khan', 'M', 22, 'B', 88, 76, 84),
    ('Meera Joshi', 'F', 19, 'B', 81, 87, 90),
    ('Ishaan Gupta', 'M', 20, 'C', 65, 72, 68),
    ('Sana Shaikh', 'F', 21, 'B', 74, 80, 86),
    ('Vivaan Rao', 'M', 19, 'C', 59, 66, 71),
    ('Aditi Kulkarni', 'F', 22, 'C', 69, 73, 75),
    ('Arjun More', 'M', 20, 'A', 90, 85, 88),
    ('Pooja Nair', 'F', 21, 'B', 83, 79, 82);

-- 3. SQL queries for student performance analysis

-- A. Show all student details
SELECT * FROM Students ORDER BY StudentID;

-- B. Average score in each subject
SELECT
    ROUND(AVG(MathScore), 2) AS AverageMath,
    ROUND(AVG(ScienceScore), 2) AS AverageScience,
    ROUND(AVG(EnglishScore), 2) AS AverageEnglish
FROM Students;

-- C. Top performer (highest total score)
SELECT
    StudentID, Name, Grade,
    MathScore + ScienceScore + EnglishScore AS TotalScore
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;

-- D. Count students per grade
SELECT Grade, COUNT(*) AS StudentCount
FROM Students
GROUP BY Grade
ORDER BY Grade;

-- E. Average subject scores by gender
SELECT
    Gender,
    ROUND(AVG(MathScore), 2) AS AverageMath,
    ROUND(AVG(ScienceScore), 2) AS AverageScience,
    ROUND(AVG(EnglishScore), 2) AS AverageEnglish
FROM Students
GROUP BY Gender
ORDER BY Gender;

-- F. Students scoring more than 80 in Mathematics
SELECT StudentID, Name, MathScore
FROM Students
WHERE MathScore > 80
ORDER BY MathScore DESC;

-- G. Update a student's grade (example: change Aditi Kulkarni's grade from C to B)
UPDATE Students
SET Grade = 'B'
WHERE StudentID = 10;

-- Verify the grade update
SELECT StudentID, Name, Grade
FROM Students
WHERE StudentID = 10;
