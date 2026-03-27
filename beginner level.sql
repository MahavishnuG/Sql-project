
-- 10 Beginner SQL Questions

use practice;
-- 1 View all data
SELECT * FROM analysis;
-- 2 Show only Attendance and Exam Score
SELECT Attendance, Exam_Score 
FROM analysis;
-- 3 Find students who scored more than 80
SELECT * 
FROM analysis
WHERE Exam_Score > 80;
-- 4 Find average exam score of all students
SELECT AVG(Exam_Score) AS avg_score 
FROM analysis;
-- 5 Count total number of students
SELECT COUNT(*) AS total_students 
FROM analysis;
-- 6 Find average score based on Gender
SELECT Gender, AVG(Exam_Score) AS avg_score
FROM analysis
GROUP BY Gender;
-- 7 Find students with attendance less than 60%
SELECT * 
FROM analysis
WHERE Attendance < 60;
-- 8 Sort students by highest marks
SELECT * 
FROM analysis
ORDER BY Exam_Score DESC;
-- 9 Find average score based on Parental Involvement
SELECT Parental_Involvement, AVG(Exam_Score) AS avg_score
FROM analysis
GROUP BY Parental_Involvement;
-- 10 Find top 5 students
SELECT *
FROM analysis
ORDER BY Exam_Score DESC
LIMIT 5;