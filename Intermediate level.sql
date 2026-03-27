-- 10 Intermediate SQL Questions

-- Data Insertion
use practice ;
CREATE TABLE Evaluation (
    Attendance INT,
    Parental_Involvement VARCHAR(20),
    Access_to_Resources VARCHAR(20),
    Extracurricular_Activities VARCHAR(10),
    Sleep_Hours INT,
    Previous_Scores INT,
    Internet_Access VARCHAR(10),
    Family_Income VARCHAR(20),
    School_Type VARCHAR(20),
    Peer_Influence VARCHAR(20),
    Parental_Education_Level VARCHAR(20),
    Gender VARCHAR(10),
    Exam_Score INT
);
INSERT INTO Evaluation VALUES
(85,'High','High','Yes',7,78,'Yes','Medium','Private','Positive','Graduate','Male',82),
(90,'High','High','Yes',8,85,'Yes','High','Private','Positive','Graduate','Female',88),
(70,'Medium','Medium','No',6,65,'Yes','Low','Government','Neutral','School','Male',68),
(60,'Low','Low','No',5,55,'No','Low','Government','Negative','School','Female',52),
(95,'High','High','Yes',7,90,'Yes','High','Private','Positive','Postgraduate','Male',92),
(80,'Medium','Medium','Yes',6,72,'Yes','Medium','Private','Neutral','Graduate','Female',75),
(88,'High','High','Yes',7,82,'Yes','High','Private','Positive','Graduate','Male',85),
(72,'Medium','Medium','No',6,68,'Yes','Low','Government','Neutral','School','Female',70),
(65,'Low','Low','No',5,60,'No','Low','Government','Negative','School','Male',58),
(92,'High','High','Yes',8,88,'Yes','High','Private','Positive','Postgraduate','Female',90),

(78,'Medium','Medium','Yes',6,70,'Yes','Medium','Private','Neutral','Graduate','Male',74),
(83,'High','High','Yes',7,80,'Yes','High','Private','Positive','Graduate','Female',81),
(68,'Low','Low','No',5,62,'No','Low','Government','Negative','School','Male',60),
(74,'Medium','Medium','Yes',6,69,'Yes','Medium','Private','Neutral','Graduate','Female',72),
(91,'High','High','Yes',8,86,'Yes','High','Private','Positive','Postgraduate','Male',89),
(77,'Medium','Medium','Yes',6,73,'Yes','Medium','Private','Neutral','Graduate','Female',76),
(69,'Low','Low','No',5,63,'No','Low','Government','Negative','School','Male',61),
(87,'High','High','Yes',7,84,'Yes','High','Private','Positive','Graduate','Female',86),
(82,'Medium','Medium','Yes',6,75,'Yes','Medium','Private','Neutral','Graduate','Male',79),
(94,'High','High','Yes',8,89,'Yes','High','Private','Positive','Postgraduate','Female',91),

(76,'Medium','Medium','Yes',6,71,'Yes','Medium','Private','Neutral','Graduate','Male',73),
(67,'Low','Low','No',5,61,'No','Low','Government','Negative','School','Female',59),
(89,'High','High','Yes',7,83,'Yes','High','Private','Positive','Graduate','Male',87),
(81,'Medium','Medium','Yes',6,74,'Yes','Medium','Private','Neutral','Graduate','Female',78),
(93,'High','High','Yes',8,87,'Yes','High','Private','Positive','Postgraduate','Male',90),
(75,'Medium','Medium','Yes',6,70,'Yes','Medium','Private','Neutral','Graduate','Female',74),
(66,'Low','Low','No',5,59,'No','Low','Government','Negative','School','Male',57),
(84,'High','High','Yes',7,81,'Yes','High','Private','Positive','Graduate','Female',83),
(79,'Medium','Medium','Yes',6,72,'Yes','Medium','Private','Neutral','Graduate','Male',77),
(96,'High','High','Yes',8,91,'Yes','High','Private','Positive','Postgraduate','Female',93),

(73,'Medium','Medium','Yes',6,68,'Yes','Medium','Private','Neutral','Graduate','Male',71),
(64,'Low','Low','No',5,58,'No','Low','Government','Negative','School','Female',56),
(86,'High','High','Yes',7,82,'Yes','High','Private','Positive','Graduate','Male',85),
(80,'Medium','Medium','Yes',6,73,'Yes','Medium','Private','Neutral','Graduate','Female',78),
(92,'High','High','Yes',8,88,'Yes','High','Private','Positive','Postgraduate','Male',90),
(78,'Medium','Medium','Yes',6,71,'Yes','Medium','Private','Neutral','Graduate','Female',75),
(65,'Low','Low','No',5,60,'No','Low','Government','Negative','School','Male',58),
(88,'High','High','Yes',7,84,'Yes','High','Private','Positive','Graduate','Female',86),
(81,'Medium','Medium','Yes',6,74,'Yes','Medium','Private','Neutral','Graduate','Male',79),
(95,'High','High','Yes',8,90,'Yes','High','Private','Positive','Postgraduate','Female',92),

(77,'Medium','Medium','Yes',6,72,'Yes','Medium','Private','Neutral','Graduate','Male',75),
(68,'Low','Low','No',5,61,'No','Low','Government','Negative','School','Female',59),
(90,'High','High','Yes',7,85,'Yes','High','Private','Positive','Graduate','Male',88),
(83,'Medium','Medium','Yes',6,76,'Yes','Medium','Private','Neutral','Graduate','Female',80),
(94,'High','High','Yes',8,89,'Yes','High','Private','Positive','Postgraduate','Male',91),
(76,'Medium','Medium','Yes',6,70,'Yes','Medium','Private','Neutral','Graduate','Female',74),
(67,'Low','Low','No',5,59,'No','Low','Government','Negative','School','Male',57),
(85,'High','High','Yes',7,82,'Yes','High','Private','Positive','Graduate','Female',84),
(82,'Medium','Medium','Yes',6,75,'Yes','Medium','Private','Neutral','Graduate','Male',79),
(93,'High','High','Yes',8,88,'Yes','High','Private','Positive','Postgraduate','Female',91);
Select count(*) from Evaluation;

-- 1 Average score by School Type
SELECT School_Type, AVG(Exam_Score) AS avg_score
FROM analysis
GROUP BY School_Type;
-- 2 Find highest and lowest exam score
SELECT MAX(Exam_Score) AS highest_score,
       MIN(Exam_Score) AS lowest_score
FROM analysis;
-- 3 Count students by Family Income
SELECT Family_Income, COUNT(*) AS total_students
FROM analysis
GROUP BY Family_Income;
-- 4 Students with above average score 
SELECT *
FROM analysis
WHERE Exam_Score > (
    SELECT AVG(Exam_Score) FROM analysis
);
-- 5 Average score based on Sleep Hours
SELECT Sleep_Hours, AVG(Exam_Score) AS avg_score
FROM analysis
GROUP BY Sleep_Hours
ORDER BY Sleep_Hours;
-- 6 Students with high attendance and high score
SELECT *
FROM analysis
WHERE Attendance > 80 AND Exam_Score > 75;
-- 7 Rank students based on marks
SELECT *,
       RANK() OVER (ORDER BY Exam_Score DESC) AS rank_position
FROM analysis;
-- 8 Performance category using CASE
SELECT 
    Exam_Score,
    CASE 
        WHEN Exam_Score >= 75 THEN 'High'
        WHEN Exam_Score >= 50 THEN 'Medium'
        ELSE 'Low'
    END AS performance_level
FROM analysis;
-- 9 Average score by Internet Access
SELECT Internet_Access, AVG(Exam_Score) AS avg_score
FROM analysis
GROUP BY Internet_Access;
-- 10 Find top scorer in each School Type 
SELECT *
FROM analysis a
WHERE Exam_Score = (
    SELECT MAX(Exam_Score)
    FROM analysis
    WHERE School_Type = a.School_Type
);
