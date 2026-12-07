-- DAY 11: ONLINE LEARNING MANAGEMENT SYSTEM

-- 1. CREATE TABLES

DROP TABLE IF EXISTS ExamResults;
DROP TABLE IF EXISTS Exams;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Age INT,
    City VARCHAR(50),
    RegistrationDate DATE
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(50),
    Specialization VARCHAR(50),
    Salary DECIMAL(10,2)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    InstructorID INT,
    CourseFee DECIMAL(10,2),
    DurationMonths INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    EnrollmentStatus VARCHAR(30),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Exams (
    ExamID INT PRIMARY KEY,
    CourseID INT,
    ExamName VARCHAR(50),
    ExamDate DATE,
    MaximumMarks INT,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE ExamResults (
    ResultID INT PRIMARY KEY,
    ExamID INT,
    StudentID INT,
    Marks INT,
    ResultStatus VARCHAR(20),
    FOREIGN KEY (ExamID) REFERENCES Exams(ExamID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- 2. INSERT STUDENTS

INSERT INTO Students VALUES
(101, 'Arun', 22, 'Chennai', '2024-01-10'),
(102, 'Bala', 24, 'Bangalore', '2024-02-15'),
(103, 'Charan', 21, 'Hyderabad', '2024-03-20'),
(104, 'Deepa', 23, 'Chennai', '2024-04-12'),
(105, 'Ezhil', 25, 'Mumbai', '2024-05-18'),
(106, 'Farhan', 22, 'Delhi', '2024-06-25'),
(107, 'Gokul', 26, 'Chennai', '2024-07-10'),
(108, 'Hari', 20, 'Bangalore', '2024-08-05'),
(109, 'Indhu', 23, 'Coimbatore', '2024-09-15'),
(110, 'Jagan', 27, 'Hyderabad', '2024-10-20'),
(111, 'Kavya', 21, 'Mumbai', '2024-11-01'),
(112, 'Lokesh', 24, 'Chennai', '2024-12-10');

-- 3. INSERT INSTRUCTORS

INSERT INTO Instructors VALUES
(201, 'Ramesh', 'SQL', 80000),
(202, 'Priya', 'Python', 90000),
(203, 'Kumar', 'Java', 85000),
(204, 'Meena', 'Data Science', 100000),
(205, 'Anand', 'Web Development', 75000),
(206, 'Divya', 'Cloud Computing', 95000);

-- 4. INSERT COURSES

INSERT INTO Courses VALUES
(301, 'SQL Fundamentals', 201, 5000, 2),
(302, 'Python Programming', 202, 8000, 3),
(303, 'Java Development', 203, 9000, 4),
(304, 'Data Science', 204, 12000, 6),
(305, 'Web Development', 205, 7000, 3),
(306, 'Cloud Computing', 206, 15000, 5),
(307, 'Advanced SQL', 201, 10000, 3),
(308, 'Machine Learning', 204, 18000, 6);

-- 5. INSERT ENROLLMENTS

INSERT INTO Enrollments VALUES
(1, 101, 301, '2025-01-05', 'Completed'),
(2, 102, 301, '2025-01-10', 'Active'),
(3, 103, 302, '2025-01-15', 'Completed'),
(4, 104, 302, '2025-01-20', 'Active'),
(5, 105, 303, '2025-02-01', 'Completed'),
(6, 106, 303, '2025-02-05', 'Active'),
(7, 107, 304, '2025-02-10', 'Completed'),
(8, 108, 304, '2025-02-15', 'Active'),
(9, 109, 305, '2025-03-01', 'Completed'),
(10, 110, 305, '2025-03-05', 'Active'),
(11, 101, 307, '2025-03-10', 'Active'),
(12, 102, 307, '2025-03-15', 'Completed'),
(13, 103, 308, '2025-04-01', 'Active'),
(14, 104, 308, '2025-04-05', 'Completed'),
(15, 105, 306, '2025-04-10', 'Active'),
(16, 106, 306, '2025-04-15', 'Completed'),
(17, 107, 301, '2025-05-01', 'Active'),
(18, 108, 302, '2025-05-05', 'Completed'),
(19, 109, 303, '2025-05-10', 'Active'),
(20, 110, 304, '2025-05-15', 'Completed'),
(21, 111, 305, '2025-05-20', 'Active'),
(22, 112, 307, '2025-05-25', 'Completed');

-- 6. INSERT EXAMS

INSERT INTO Exams VALUES
(401, 301, 'SQL Test 1', '2025-02-01', 100),
(402, 302, 'Python Test 1', '2025-02-10', 100),
(403, 303, 'Java Test 1', '2025-02-20', 100),
(404, 304, 'Data Science Test', '2025-03-01', 100),
(405, 305, 'Web Development Test', '2025-03-10', 100),
(406, 307, 'Advanced SQL Test', '2025-04-01', 100),
(407, 306, 'Cloud Test', '2025-04-10', 100),
(408, 308, 'Machine Learning Test', '2025-04-20', 100);

-- 7. INSERT EXAM RESULTS

INSERT INTO ExamResults VALUES
(1, 401, 101, 85, 'Pass'),
(2, 401, 102, 72, 'Pass'),
(3, 401, 107, 65, 'Pass'),
(4, 402, 103, 90, 'Pass'),
(5, 402, 104, 45, 'Fail'),
(6, 403, 105, 78, 'Pass'),
(7, 403, 106, 55, 'Pass'),
(8, 404, 107, 95, 'Pass'),
(9, 404, 108, 60, 'Pass'),
(10, 405, 109, 88, 'Pass'),
(11, 405, 110, 40, 'Fail'),
(12, 406, 101, 92, 'Pass'),
(13, 406, 102, 81, 'Pass'),
(14, 407, 105, 70, 'Pass'),
(15, 407, 106, 35, 'Fail'),
(16, 408, 103, 96, 'Pass'),
(17, 408, 104, 75, 'Pass'),
(18, 401, 112, 89, 'Pass'),
(19, 402, 108, 67, 'Pass'),
(20, 403, 109, 82, 'Pass');

-- =====================================================
-- DAY 11: 40 SQL PRACTICE TASKS
-- =====================================================

-- BASIC QUERIES

-- 1. Display all students.
SELECT *
FROM Students;

-- 2. Find students older than 23.
SELECT *
FROM Students
WHERE Age > 23;

-- 3. Find students from Chennai.
SELECT *
FROM Students
WHERE City = 'Chennai';

-- 4. Find courses costing more than 10000.
SELECT *
FROM Courses
WHERE CourseFee > 10000;

-- 5. Find courses with duration greater than 3 months.
SELECT *
FROM Courses
WHERE DurationMonths > 3;

-- AGGREGATE FUNCTIONS

-- 6. Find the total number of students.
SELECT COUNT(*) AS TotalStudents
FROM Students;

-- 7. Find the average course fee.
SELECT AVG(CourseFee) AS AverageCourseFee
FROM Courses;

-- 8. Count students city-wise.
SELECT City, COUNT(*) AS StudentCount
FROM Students
GROUP BY City;

-- 9. Find total enrollments for each course.
SELECT
    CourseID,
    COUNT(*) AS TotalEnrollments
FROM Enrollments
GROUP BY CourseID;

-- 10. Find courses having more than two enrollments.
SELECT
    CourseID,
    COUNT(*) AS EnrollmentCount
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(*) > 2;

-- JOINS

-- 11. Display course names with instructor names.
SELECT
    C.CourseName,
    I.InstructorName
FROM Courses C
INNER JOIN Instructors I
ON C.InstructorID = I.InstructorID;

-- 12. Display student names with their enrolled courses.
SELECT
    S.StudentName,
    C.CourseName,
    E.EnrollmentStatus
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

-- 13. Find students who have not enrolled in any course.
SELECT S.*
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
WHERE E.EnrollmentID IS NULL;

-- 14. Find courses having no enrollments.
SELECT C.*
FROM Courses C
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
WHERE E.EnrollmentID IS NULL;

-- 15. Find instructors who teach more than one course.
SELECT
    I.InstructorName,
    COUNT(C.CourseID) AS CourseCount
FROM Instructors I
INNER JOIN Courses C
ON I.InstructorID = C.InstructorID
GROUP BY I.InstructorID, I.InstructorName
HAVING COUNT(C.CourseID) > 1;

-- ENROLLMENT ANALYSIS

-- 16. Count active enrollments course-wise.
SELECT
    C.CourseName,
    COUNT(E.EnrollmentID) AS ActiveEnrollments
FROM Courses C
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
AND E.EnrollmentStatus = 'Active'
GROUP BY C.CourseID, C.CourseName;

-- 17. Find students enrolled in more than one course.
SELECT
    S.StudentName,
    COUNT(E.CourseID) AS CourseCount
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
GROUP BY S.StudentID, S.StudentName
HAVING COUNT(E.CourseID) > 1;

-- 18. Find completed enrollments.
SELECT *
FROM Enrollments
WHERE EnrollmentStatus = 'Completed';

-- 19. Find the latest enrollment.
SELECT *
FROM Enrollments
ORDER BY EnrollmentDate DESC, EnrollmentID DESC
LIMIT 1;

-- 20. Find total enrollment count for each student.
SELECT
    S.StudentName,
    COUNT(E.EnrollmentID) AS TotalEnrollments
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
GROUP BY S.StudentID, S.StudentName;

-- EXAM ANALYSIS

-- 21. Display student names with their exam marks.
SELECT
    S.StudentName,
    ER.Marks,
    ER.ResultStatus
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID;

-- 22. Find students scoring more than 80 marks.
SELECT
    S.StudentName,
    ER.Marks
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID
WHERE ER.Marks > 80;

-- 23. Find the average marks for each exam.
SELECT
    E.ExamName,
    AVG(ER.Marks) AS AverageMarks
FROM Exams E
INNER JOIN ExamResults ER
ON E.ExamID = ER.ExamID
GROUP BY E.ExamID, E.ExamName;

-- 24. Find the highest marks in each exam.
SELECT
    E.ExamName,
    MAX(ER.Marks) AS HighestMarks
FROM Exams E
INNER JOIN ExamResults ER
ON E.ExamID = ER.ExamID
GROUP BY E.ExamID, E.ExamName;

-- 25. Count pass and fail results.
SELECT
    ResultStatus,
    COUNT(*) AS ResultCount
FROM ExamResults
GROUP BY ResultStatus;

-- SUBQUERIES

-- 26. Find students who scored above the overall average marks.
SELECT
    S.StudentName,
    ER.Marks
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID
WHERE ER.Marks > (
    SELECT AVG(Marks)
    FROM ExamResults
);

-- 27. Find the student with the highest exam marks.
SELECT
    S.StudentName,
    ER.Marks
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID
WHERE ER.Marks = (
    SELECT MAX(Marks)
    FROM ExamResults
);

-- 28. Find the second highest distinct exam mark.
SELECT DISTINCT Marks
FROM ExamResults
ORDER BY Marks DESC
OFFSET 1 LIMIT 1;

-- 29. Find students who passed at least one exam.
SELECT *
FROM Students S
WHERE EXISTS (
    SELECT 1
    FROM ExamResults ER
    WHERE ER.StudentID = S.StudentID
      AND ER.ResultStatus = 'Pass'
);

-- 30. Find students who failed at least one exam.
SELECT *
FROM Students S
WHERE EXISTS (
    SELECT 1
    FROM ExamResults ER
    WHERE ER.StudentID = S.StudentID
      AND ER.ResultStatus = 'Fail'
);

-- CASE AND CTE

-- 31. Categorize students based on marks.
SELECT
    S.StudentName,
    ER.Marks,
    CASE
        WHEN ER.Marks >= 90 THEN 'Excellent'
        WHEN ER.Marks >= 75 THEN 'Good'
        WHEN ER.Marks >= 50 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS Performance
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID;

-- 32. Calculate course revenue based on enrollment count.
SELECT
    C.CourseName,
    C.CourseFee,
    COUNT(E.EnrollmentID) AS TotalEnrollments,
    COUNT(E.EnrollmentID) * C.CourseFee AS TotalRevenue
FROM Courses C
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName, C.CourseFee;

-- 33. Find total marks scored by each student using a CTE.
WITH StudentMarks AS (
    SELECT
        StudentID,
        SUM(Marks) AS TotalMarks,
        AVG(Marks) AS AverageMarks
    FROM ExamResults
    GROUP BY StudentID
)
SELECT
    S.StudentName,
    SM.TotalMarks,
    SM.AverageMarks
FROM Students S
INNER JOIN StudentMarks SM
ON S.StudentID = SM.StudentID;

-- WINDOW FUNCTIONS

-- 34. Rank students based on marks within each exam.
SELECT
    ExamID,
    StudentID,
    Marks,
    RANK() OVER (
        PARTITION BY ExamID
        ORDER BY Marks DESC
    ) AS ExamRank
FROM ExamResults;

-- 35. Find the top scorer in each exam.
WITH ExamRanks AS (
    SELECT
        ExamID,
        StudentID,
        Marks,
        ROW_NUMBER() OVER (
            PARTITION BY ExamID
            ORDER BY Marks DESC, StudentID
        ) AS RowNum
    FROM ExamResults
)
SELECT
    E.ExamName,
    S.StudentName,
    ER.Marks
FROM ExamRanks ER
INNER JOIN Exams E
ON ER.ExamID = E.ExamID
INNER JOIN Students S
ON ER.StudentID = S.StudentID
WHERE ER.RowNum = 1;

-- 36. Find the previous exam marks for each student.
SELECT
    StudentID,
    ExamID,
    Marks,
    LAG(Marks) OVER (
        PARTITION BY StudentID
        ORDER BY ExamID
    ) AS PreviousMarks
FROM ExamResults;

-- 37. Calculate running total of marks for each student.
SELECT
    StudentID,
    ExamID,
    Marks,
    SUM(Marks) OVER (
        PARTITION BY StudentID
        ORDER BY ExamID
    ) AS RunningTotal
FROM ExamResults;

-- ADVANCED INTERVIEW QUESTIONS

-- 38. Find the second highest scorer in each exam.
WITH ExamRanks AS (
    SELECT
        ExamID,
        StudentID,
        Marks,
        DENSE_RANK() OVER (
            PARTITION BY ExamID
            ORDER BY Marks DESC
        ) AS ExamRank
    FROM ExamResults
)
SELECT
    E.ExamName,
    S.StudentName,
    ER.Marks
FROM ExamRanks ER
INNER JOIN Exams E
ON ER.ExamID = E.ExamID
INNER JOIN Students S
ON ER.StudentID = S.StudentID
WHERE ER.ExamRank = 2;

-- 39. Find courses whose average exam marks are
-- greater than the overall average marks.
WITH CourseAverages AS (
    SELECT
        E.CourseID,
        AVG(ER.Marks) AS AverageMarks
    FROM Exams E
    INNER JOIN ExamResults ER
    ON E.ExamID = ER.ExamID
    GROUP BY E.CourseID
)
SELECT
    C.CourseName,
    CA.AverageMarks
FROM CourseAverages CA
INNER JOIN Courses C
ON CA.CourseID = C.CourseID
WHERE CA.AverageMarks > (
    SELECT AVG(Marks)
    FROM ExamResults
);

-- 40. Find students who scored above 75 in every
-- exam they attempted.
SELECT
    S.StudentID,
    S.StudentName
FROM Students S
INNER JOIN ExamResults ER
ON S.StudentID = ER.StudentID
GROUP BY S.StudentID, S.StudentName
HAVING MIN(ER.Marks) > 75;

