CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Grade VARCHAR(10),
    MathScore INT,
    ScienceScore INT,
    EnglishScore INT
);

INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
VALUES
('John Doe', 'Male', 16, '10th', 85, 78, 90),
('Alice Smith', 'Female', 15, '9th', 92, 88, 95),
('Michael Lee', 'Male', 16, '10th', 70, 75, 80),
('Sophia Brown', 'Female', 14, '9th', 88, 90, 84),
('David Wilson', 'Male', 17, '11th', 95, 89, 93),
('Emma Davis', 'Female', 16, '10th', 76, 85, 79),
('James Miller', 'Male', 15, '9th', 82, 77, 88),
('Olivia Taylor', 'Female', 17, '11th', 91, 94, 89),
('Daniel Anderson', 'Male', 14, '8th', 68, 72, 70),
('Isabella Thomas', 'Female', 16, '10th', 87, 90, 92);


SELECT * FROM Students;
SELECT 
    AVG(MathScore) AS AvgMath,
    AVG(ScienceScore) AS AvgScience,
    AVG(EnglishScore) AS AvgEnglish
FROM Students;

SELECT Name,
       (MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;
SELECT Grade, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Grade;
SELECT Gender,
       AVG(MathScore),
       AVG(ScienceScore),
       AVG(EnglishScore)
FROM Students
GROUP BY Gender;
SELECT *
FROM Students
WHERE MathScore > 80;
UPDATE Students
SET Grade = '11th'
WHERE Name = 'John Doe';
SELECT Name, Grade FROM Students WHERE Name = 'John Doe';




