-- Create and use database
CREATE DATABASE IF NOT EXISTS StudentInformationSystem;
USE StudentInformationSystem;

SET FOREIGN_KEY_CHECKS=0;

-- Drop tables if they exist (in reverse dependency order)
DROP TABLE IF EXISTS STUDENT_GRADE;
DROP TABLE IF EXISTS CLASS;
DROP TABLE IF EXISTS APPROVED_INSTRUCTOR;
DROP TABLE IF EXISTS ROOM;
DROP TABLE IF EXISTS COURSE;
DROP TABLE IF EXISTS INSTRUCTOR;
DROP TABLE IF EXISTS STUDENT;
DROP TABLE IF EXISTS CAMPUS;

SET FOREIGN_KEY_CHECKS=1;

-- CAMPUS table (Independent - no foreign keys)
CREATE TABLE CAMPUS (
    Campus_Name VARCHAR(100) PRIMARY KEY,
    Address VARCHAR(255),
    Zip VARCHAR(10),
    Phone_No VARCHAR(15)
);

-- STUDENT table (Independent - no foreign keys based on ERD)
CREATE TABLE STUDENT (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    Last_Name VARCHAR(50) NOT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Address VARCHAR(255),
    Zip VARCHAR(10),
    Major VARCHAR(50),
    Class VARCHAR(20),
    Status VARCHAR(20)
);

-- INSTRUCTOR table (Independent - no foreign keys)
CREATE TABLE INSTRUCTOR (
    Instructor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Last_Name VARCHAR(50) NOT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Address VARCHAR(255),
    Zip VARCHAR(10),
    Office_No VARCHAR(20)
);

-- COURSE table (Independent - no foreign keys)
CREATE TABLE COURSE (
    Course_No VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    CreditHours INT CHECK (CreditHours BETWEEN 1 AND 4)
);

-- ROOM table (Depends on CAMPUS)
CREATE TABLE ROOM (
    Room_No VARCHAR(10),
    Campus_Name VARCHAR(100),
    Facility VARCHAR(100),
    Capacity INT,
    PRIMARY KEY (Room_No, Campus_Name),
    FOREIGN KEY (Campus_Name) REFERENCES CAMPUS(Campus_Name) 
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- APPROVED_INSTRUCTOR table (Junction table - depends on INSTRUCTOR and COURSE)
CREATE TABLE APPROVED_INSTRUCTOR (
    Instructor_ID INT,
    Course_No VARCHAR(10),
    PRIMARY KEY (Instructor_ID, Course_No),
    FOREIGN KEY (Instructor_ID) REFERENCES INSTRUCTOR(Instructor_ID) 
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Course_No) REFERENCES COURSE(Course_No) 
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- CLASS table (Depends on COURSE, INSTRUCTOR, and ROOM)
CREATE TABLE CLASS (
    Class_ID INT AUTO_INCREMENT,
    Course_No VARCHAR(10),
    Section_No VARCHAR(10),
    Semester_Name VARCHAR(20),
    Years YEAR,
    Instructor_ID INT,
    Room_No VARCHAR(10),
    Campus_Name VARCHAR(100),
    Start_Date DATE,
    Start_Time TIME,
    PRIMARY KEY (Class_ID, Course_No),
    FOREIGN KEY (Course_No) REFERENCES COURSE(Course_No) 
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (Instructor_ID) REFERENCES INSTRUCTOR(Instructor_ID) 
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (Room_No, Campus_Name) REFERENCES ROOM(Room_No, Campus_Name) 
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- STUDENT_GRADE table (Junction table - depends on STUDENT and CLASS)
CREATE TABLE STUDENT_GRADE (
    Student_ID INT,
    Class_ID INT,
    Course_No VARCHAR(10),
    Student_Grade ENUM('A', 'B', 'C', 'D', 'E', 'F', 'W') DEFAULT 'E',
    PRIMARY KEY (Student_ID, Class_ID, Course_No),
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID) 
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Class_ID, Course_No) REFERENCES CLASS(Class_ID, Course_No) 
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Step 7: Data Table Addition (Insert minimum 2-3 rows per table)
-- Insert in dependency order (parent tables first)

-- Insert CAMPUS data
INSERT INTO CAMPUS (Campus_Name, Address, Zip, Phone_No) VALUES
('Main Campus', '344 W University Ave, Springfield, IL', '62701', '217-555-5720'),
('North Campus', '9345 College St, Springfield, IL', '62709', '217-555-0210'),
('West Campus', '712 Education Dr, Springfield, IL', '62723', '217-555-0560');

-- Insert STUDENT data
INSERT INTO STUDENT (Last_Name, First_Name, Address, Zip, Major, Class, Status) VALUES
('Wilson', 'Alice', '324 Student St, Springfield, IL', '62732', 'Computer Science', 'Junior', 'Active'),
('Brown', 'Bob', '121 College Ave, Springfield, IL', '62712', 'Mathematics', 'Senior', 'Active'),
('Davis', 'Carol', '334 University Rd, Springfield, IL', '62711', 'English', 'Sophomore', 'Active');

-- Insert INSTRUCTOR data
INSERT INTO INSTRUCTOR (Last_Name, First_Name, Address, Zip, Office_No) VALUES
('Smith', 'John', '500 Faculty Row, Springfield, IL', '62701', 'SCI-201'),
('Doe', 'Jane', '501 Faculty Row, Springfield, IL', '62701', 'MATH-105'),
('Johnson', 'Michael', '502 Faculty Row, Springfield, IL', '62702', 'ENG-301');

-- Insert COURSE data
INSERT INTO COURSE (Course_No, Course_Name, CreditHours) VALUES
('CS101', 'Introduction to Computer Science', 3),
('MATH200', 'College Algebra', 4),
('ENG101', 'English Composition', 3);

-- Insert ROOM data
INSERT INTO ROOM (Room_No, Campus_Name, Facility, Capacity) VALUES
('101', 'Main Campus', 'Science Hall', 30),
('205', 'Main Campus', 'Math Building', 25),
('301', 'North Campus', 'Liberal Arts Center', 35);

-- Insert APPROVED_INSTRUCTOR data
INSERT INTO APPROVED_INSTRUCTOR (Instructor_ID, Course_No) VALUES
(1, 'CS101'),
(2, 'MATH200'),
(3, 'ENG101'),
(1, 'MATH200');

-- Insert CLASS data
INSERT INTO CLASS (Course_No, Section_No, Semester_Name, Years, Instructor_ID, Room_No, Campus_Name, Start_Date, Start_Time) VALUES
('CS101', '001', 'Fall 2024', 2024, 1, '101', 'Main Campus', '2024-08-20', '09:00:00'),
('MATH200', '001', 'Fall 2024', 2024, 2, '205', 'Main Campus', '2024-08-20', '11:00:00'),
('ENG101', '001', 'Spring 2024', 2024, 3, '301', 'North Campus', '2024-01-15', '14:00:00');

-- Insert STUDENT_GRADE data
INSERT INTO STUDENT_GRADE (Student_ID, Class_ID, Course_No, Student_Grade) VALUES
(1, 1, 'CS101', 'A'),
(1, 2, 'MATH200', 'B'),
(2, 1, 'CS101', 'B'),
(2, 3, 'ENG101', 'A'),
(3, 2, 'MATH200', 'C'),
(3, 3, 'ENG101', 'A');

-- Step 8: Script finalization commands
COMMIT;

-- Show all tables created
SHOW TABLES;

-- Display data from each table
SELECT 'CAMPUS Table:' as 'Table_Name';
SELECT * FROM CAMPUS;

SELECT 'STUDENT Table:' as 'Table_Name';
SELECT * FROM STUDENT;

SELECT 'INSTRUCTOR Table:' as 'Table_Name';
SELECT * FROM INSTRUCTOR;

SELECT 'COURSE Table:' as 'Table_Name';
SELECT * FROM COURSE;

SELECT 'ROOM Table:' as 'Table_Name';
SELECT * FROM ROOM;

SELECT 'APPROVED_INSTRUCTOR Table:' as 'Table_Name';
SELECT * FROM APPROVED_INSTRUCTOR;

SELECT 'CLASS Table:' as 'Table_Name';
SELECT * FROM CLASS;

SELECT 'STUDENT_GRADE Table:' as 'Table_Name';
SELECT * FROM STUDENT_GRADE;