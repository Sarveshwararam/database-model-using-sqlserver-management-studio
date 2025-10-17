-- TASK 1: CREATE DATABASE MODEL

IF OBJECT_ID('tempdb..#Participants') IS NOT NULL DROP TABLE #Participants;
IF OBJECT_ID('tempdb..#Camps') IS NOT NULL DROP TABLE #Camps;
IF OBJECT_ID('tempdb..#Visits') IS NOT NULL DROP TABLE #Visits;

-- Table 1: Participants (People attending camps)
CREATE TABLE #Participants (
    ParticipantID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    MiddleName NVARCHAR(50) NULL,
    LastName NVARCHAR(50),
    Gender CHAR(1),
    DateOfBirth DATE,
    Email NVARCHAR(100),
    PersonalPhone NVARCHAR(15)
);

-- Table 2: Camps (Details of each camp)
CREATE TABLE #Camps (
    CampID INT IDENTITY(1,1) PRIMARY KEY,
    CampTitle NVARCHAR(100),
    StartDate DATE,
    EndDate DATE,
    Price DECIMAL(10,2),
    Capacity INT
);

-- Table 3: Visits (Tracks which participant attended which camp and when)
CREATE TABLE #Visits (
    VisitID INT IDENTITY(1,1) PRIMARY KEY,
    ParticipantID INT,
    CampID INT,
    VisitDate DATE,
    FOREIGN KEY (ParticipantID) REFERENCES #Participants(ParticipantID),
    FOREIGN KEY (CampID) REFERENCES #Camps(CampID)
);

-- TASK 2: POPULATE PARTICIPANTS WITH 5000 REALISTIC PEOPLE

DECLARE @FemaleNames TABLE (Name NVARCHAR(50));
INSERT INTO @FemaleNames VALUES
('Shruthi'),('Tanya'),('Monica'),('Lakshmi'),('Priya'),('Divya'),('Kavya'),('Pooja'),('Sneha'),('Anita');

DECLARE @MaleNames TABLE (Name NVARCHAR(50));
INSERT INTO @MaleNames VALUES
('Raja'),('Rakesh'),('Vijay'),('Amit'),('Rahul'),('Suresh'),('Manoj'),('Kiran'),('Arun'),('Deepak');

DECLARE @LastNames TABLE (Name NVARCHAR(50));
INSERT INTO @LastNames VALUES
('Sharma'),('Reddy'),('Kumar'),('Iyer'),('Nair'),('Patel'),('Verma'),('Gowda'),('Singh'),('Das');

DECLARE @i INT = 1;
WHILE @i <= 5000
BEGIN
    DECLARE @Gender CHAR(1);
    DECLARE @FirstName NVARCHAR(50);
    DECLARE @LastName NVARCHAR(50);
    DECLARE @DOB DATE;

    IF RAND(CHECKSUM(NEWID())) < 0.65
    BEGIN
        SET @Gender = 'F';
        SELECT TOP 1 @FirstName = Name FROM @FemaleNames ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SET @Gender = 'M';
        SELECT TOP 1 @FirstName = Name FROM @MaleNames ORDER BY NEWID();
    END

    SELECT TOP 1 @LastName = Name FROM @LastNames ORDER BY NEWID();

    DECLARE @AgeGroupRand FLOAT = RAND(CHECKSUM(NEWID()));
    DECLARE @Age INT;

    IF @AgeGroupRand < 0.18
        SET @Age = 7 + CAST(RAND(CHECKSUM(NEWID())) * 6 AS INT);
    ELSE IF @AgeGroupRand < 0.45
        SET @Age = 13 + CAST(RAND(CHECKSUM(NEWID())) * 2 AS INT);
    ELSE IF @AgeGroupRand < 0.65
        SET @Age = 15 + CAST(RAND(CHECKSUM(NEWID())) * 3 AS INT);
    ELSE
        SET @Age = 18 + CAST(RAND(CHECKSUM(NEWID())) * 2 AS INT);

    SET @DOB = DATEADD(YEAR, -@Age, GETDATE());

    INSERT INTO #Participants (FirstName, MiddleName, LastName, Gender, DateOfBirth, Email, PersonalPhone)
    VALUES (
        @FirstName,
        NULL,
        @LastName,
        @Gender,
        @DOB,
        LOWER(@FirstName + '.' + @LastName + CAST(@i AS NVARCHAR(5)) + '@mail.com'),
        '98' + CAST(10000000 + (ABS(CHECKSUM(NEWID())) % 90000000) AS NVARCHAR(10))
    );

    SET @i += 1;
END

INSERT INTO #Camps (CampTitle, StartDate, EndDate, Price, Capacity)
VALUES
('Nature Adventure', '2023-05-10', '2023-05-20', 5000, 50),
('Coding Bootcamp', '2023-06-01', '2023-06-15', 8000, 40),
('Sports Fiesta', '2023-07-05', '2023-07-12', 4000, 60),
('Art & Craft Week', '2023-08-01', '2023-08-08', 3000, 30);

DECLARE @TotalVisits INT = 8000;
SET @i = 1;
WHILE @i <= @TotalVisits
BEGIN
    INSERT INTO #Visits (ParticipantID, CampID, VisitDate)
    VALUES (
        (SELECT TOP 1 ParticipantID FROM #Participants ORDER BY NEWID()),
        (SELECT TOP 1 CampID FROM #Camps ORDER BY NEWID()),
        DATEADD(DAY, -ABS(CHECKSUM(NEWID()) % 1095), GETDATE()) -- random date in last 3 years
    );
    SET @i += 1;
END

-- TASK 3: QUERY FOR GENDER DISTRIBUTION BY GENERATION

SELECT 
    CASE 
        WHEN YEAR(DateOfBirth) >= 2013 THEN 'Gen Alpha'
        WHEN YEAR(DateOfBirth) BETWEEN 1997 AND 2012 THEN 'Gen Z'
        WHEN YEAR(DateOfBirth) BETWEEN 1981 AND 1996 THEN 'Millennials'
        ELSE 'Gen X'
    END AS Generation,
    Gender,
    COUNT(*) AS CountPeople
FROM #Participants
GROUP BY 
    CASE 
        WHEN YEAR(DateOfBirth) >= 2013 THEN 'Gen Alpha'
        WHEN YEAR(DateOfBirth) BETWEEN 1997 AND 2012 THEN 'Gen Z'
        WHEN YEAR(DateOfBirth) BETWEEN 1981 AND 1996 THEN 'Millennials'
        ELSE 'Gen X'
    END,
    Gender
ORDER BY Generation, Gender;


SELECT p.FirstName, p.LastName, COUNT(v.VisitID) AS TotalVisits
FROM #Participants p
JOIN #Visits v ON p.ParticipantID = v.ParticipantID
WHERE p.FirstName = 'Lakshmi'
  AND v.VisitDate >= DATEADD(YEAR, -3, GETDATE())
GROUP BY p.FirstName, p.LastName;



SELECT * FROM #Participants;
SELECT * FROM #Camps;
SELECT * FROM #Visits;

	