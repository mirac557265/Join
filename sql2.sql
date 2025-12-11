CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Faculties (
    FacultyID INT PRIMARY KEY AUTO_INCREMENT,
    FacultyName VARCHAR(100) NOT NULL,
    DeanName VARCHAR(100)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    FacultyID INT,
    EnrollmentYear INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
    ON DELETE SET NULL
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT,
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    Grade DECIMAL(4,2),
    Semester VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE KEY (StudentID, CourseID)
);

INSERT INTO Faculties (FacultyName, DeanName) VALUES
('Faculty 1', 'Dean 1'),
('Faculty 2', 'Dean 2'),
('Faculty 3', 'Dean 3'),
('Faculty 4', 'Dean 4'),
('Faculty 5', 'Dean 5');

INSERT INTO Students (FirstName, LastName, FacultyID, EnrollmentYear) VALUES
('Name 1', 'Surname 1', 1, 2023),
('Name 2', 'Surname 2', 2, 2022),
('Name 3', 'Surname 3', 1, 2022),
('Name 4', 'Surname 4', 3, 2024),
('Name 5', 'Surname 5', 4, 2023),
('Name 6', 'Surname 6', 1, 2022),
('Name 7', 'Surname 7', NULL, 2024);

INSERT INTO Courses (CourseName, Credits, FacultyID) VALUES
('Course 1', 5, 1),
('Course 2', 6, 2),
('Course 3', 4, 3),
('Course 4', 5, 4),
('Course 5', 5, 1),
('Course 6', 4, 2);

INSERT INTO Grades (StudentID, CourseID, Grade, Semester) VALUES
(1, 1, 92.50, 'Semester 1'),
(2, 2, 78.00, 'Semester 2'),
(3, 1, 85.00, 'Semester 3'),
(4, 3, 65.50, 'Semester 4'),
(1, 5, 95.00, 'Semester 1'),
(5, 4, 88.75, 'Semester 3'),
(3, 5, 75.00, 'Semester 3'),
(2, 6, 90.00, 'Semester 2');

SELECT
    S.FirstName AS Student_First_Name,
    S.LastName AS Student_Last_Name,
    C.CourseName AS Course_Name,
    G.Grade AS Grade
FROM
    Grades G
JOIN
    Students S ON G.StudentID = S.StudentID
JOIN
    Courses C ON G.CourseID = C.CourseID
WHERE
    G.Grade > 80
ORDER BY
    G.Grade DESC;

SELECT
    FirstName,
    LastName,
    EnrollmentYear,
    FacultyID
FROM
    Students
WHERE
    EnrollmentYear = 2022 AND FacultyID = 1;

SELECT
    S.FirstName AS Student_First_Name,
    S.LastName AS Student_Last_Name,
    C.CourseName AS Course_Name,
    G.Grade AS Grade,
    F.FacultyName AS Faculty_Name
FROM
    Grades G
INNER JOIN
    Students S ON G.StudentID = S.StudentID
INNER JOIN
    Courses C ON G.CourseID = C.CourseID
INNER JOIN
    Faculties F ON S.FacultyID = F.FacultyID;

SELECT
    S.FirstName AS Student_First_Name,
    S.LastName AS Student_Last_Name,
    F.FacultyName AS Faculty_Name,
    C.CourseName AS Course_Name,
    G.Grade AS Grade
FROM
    Students S
LEFT JOIN
    Faculties F ON S.FacultyID = F.FacultyID
LEFT JOIN
    Grades G ON S.StudentID = G.StudentID
LEFT JOIN
    Courses C ON G.CourseID = C.CourseID
ORDER BY
    S.LastName;

SELECT
    C.CourseName AS Course_Name,
    S.FirstName AS Student_First_Name,
    S.LastName AS Student_Last_Name,
    G.Grade AS Grade
FROM
    Courses C
LEFT JOIN
    Grades G ON C.CourseID = G.CourseID
LEFT JOIN
    Students S ON G.StudentID = S.StudentID
ORDER BY
    C.CourseName, S.LastName;