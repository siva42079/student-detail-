CREATE DATABASE Samples;
USE Samples;
CREATE TABLE Stud (
    reg_no INT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    department VARCHAR(40) NOT NULL,
    year INT NOT NULL
);
INSERT INTO Stud (reg_no, name, department, year) 
VALUES
    (111, 'SIVA', 'AI&DS', 4),
    (122, 'MOHAN', 'CSS', 4),
    (123, 'LOKESH', 'ECE', 4),
    (124, 'KASI', 'CSS', 4);
SELECT * FROM Stud;
update stud
set phone_num = '9324673934'
where reg_no in(111,122,123,124);
SELECT * FROM Stud;
SELECT COUNT(*)AS tot_Student FROM Stud;
SELECT MAX(year) AS max_yr FROM stud;
SELECT MIN(year) AS min_yr FROM Stud;
SELECT AVG(year) AS av_yr FROM Stud;
SELECT department,MAX(year) AS max_yr FROM Stud;
ORDER BY YEAR ASC;
SELECT * FROM Stud
ORDER BY name;
SELECT * FROM Stud
ORDER BY department DESC;
SELECT UPPER(department) AS dep_upr FROM Stud;
SELECT UPPER(name) AS name_up FROM Stud;
SELECT LOWER(name) AS name_up FROM Stud;
SELECT LEFT(name,3) AS srt FROM Stud;
SELECT name,LENGTH(name) AS name_ln FROM Stud;
SELECT CONCAT(name,' 😀😀😀😀😀 ' ,department)AS combine FROM Stud;
SELECT name,year,year + 1 AS nx_yr FROM Stud;
SELECT reg_no,MOD(reg_no,2) AS odr FROM Stud;
SELECT reg_no,MOD(reg_no,2) AS eve FROM Stud;
ALTER TABLE Stud
ADD Date_Detail DATE;
SELECT * FROM Stud;
UPDATE Stud SET Date_Detail='2021-08-18' WHERE reg_no = 111 ;
UPDATE Stud SET Date_Detail='2022-11-15' WHERE reg_no = 122 ;
UPDATE Stud SET Date_Detail='2024-2-29' WHERE reg_no = 123 ;
UPDATE Stud SET Date_Detail='2025-1-26' WHERE reg_no = 124 ;
ALTER TABLE Stud
ADD num_detail int not null;
SELECT * FROM Stud;
UPDATE Stud SET num_detail='93479393' WHERE reg_no in(111,122,123,124);
SELECT * FROM Stud;
SELECT CURDATE();
SELECT CURTIME();
SELECT reg_no,name,YEAR(Date_Detail) AS yr FROM Stud;