show databases;
use students;

-- Create Student table
CREATE TABLE Student (
    studentId INT PRIMARY KEY,
    studentName VARCHAR(50),
    GPA DECIMAL(3,2)
);

-- Create Apply table
CREATE TABLE Apply (
    studentId INT,
    hallId CHAR(2),
    hallName VARCHAR(10),
    applyDate DATETIME
);

-- Create Trigger for automatic hall assignment based on GPA
DELIMITER //

CREATE TRIGGER insert_apply_record
AFTER INSERT ON Student
FOR EACH ROW
BEGIN
    DECLARE hallId CHAR(2);
    DECLARE hallName VARCHAR(10);

    IF NEW.GPA > 3.9 THEN
        SET hallId = '01';
        SET hallName = 'BB';
    ELSEIF NEW.GPA > 3.7 THEN
        SET hallId = '02';
        SET hallName = 'ZR';
    ELSEIF NEW.GPA > 3.5 THEN
        SET hallId = '03';
        SET hallName = 'MB';
    ELSEIF NEW.GPA > 3.3 THEN
        SET hallId = '04';
        SET hallName = 'SJ';
    ELSEIF NEW.GPA > 3.1 THEN
        SET hallId = '05';
        SET hallName = 'FH';
    END IF;

    IF hallId IS NOT NULL THEN
        INSERT INTO Apply (studentId, hallId, hallName, applyDate)
        VALUES (NEW.studentId, hallId, hallName, NOW());
    END IF;
END;
//
DELIMITER ;

-- Insert data into Student table
INSERT INTO Student VALUES
(101, 'Rahim', 3.95),
(102, 'Karim', 3.80),
(103, 'Sakib', 3.55),
(104, 'Hena', 3.35),
(105, 'Masud', 3.15),
(106, 'Nobir', 2.95);

-- Display records from both tables
SELECT * FROM Student;
SELECT * FROM Apply;
