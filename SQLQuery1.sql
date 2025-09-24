--TASK 3 (a)
-- Create Database
CREATE DATABASE ESpaceDB;

USE ESpaceDB;

-- Create Tables
CREATE TABLE Colonist (
    ColonistID INT PRIMARY KEY,
    FirstName VARCHAR(50),
	MiddleName VARCHAR(50),
    LastName VARCHAR(50),
	DOB DATE,
    Gender VARCHAR(10),
	ContactNO VARCHAR(20),
	CivilStatus VARCHAR(20),
	Qualification VARCHAR(255),
	EarthAddress VARCHAR(100)

);

CREATE TABLE Dependent (
    DependentID INT IDENTITY(1,1) PRIMARY KEY,
	ColonistID INT NOT NULL FOREIGN KEY REFERENCES Colonist(ColonistID),
    Name VARCHAR(100),
	DOB DATE,
    Gender VARCHAR(10),
	RelationshipToColonist VARCHAR(50)
);

CREATE TABLE House (
	LotNo INT PRIMARY KEY,
	NoOfRooms INT,
	SquareFeet DECIMAL(10,2)
);

CREATE TABLE ColonistHouse (
	ColonistID INT FOREIGN KEY REFERENCES Colonist(ColonistID),
	LotNo INT FOREIGN KEY REFERENCES House(LotNo),
	PRIMARY KEY (ColonistID,LotNo)
);

CREATE TABLE Job (
	JobID INT IDENTITY(1,1) PRIMARY KEY,
	JobName VARCHAR(100),
	JobDescription VARCHAR(200)
);

CREATE TABLE ColonistJob (
	ColonistID INT FOREIGN KEY REFERENCES Colonist(ColonistID),
	JobID INT FOREIGN KEY REFERENCES Job(JobID),
	PRIMARY KEY (ColonistID,JobID)
);

CREATE TABLE EJet (
    JetCode VARCHAR(20) PRIMARY KEY,
    Type VARCHAR(50),
	Weight DECIMAL(10,2),
    PowerSource VARCHAR(50),
	PassengerSeats INT,
	NuclearEnginePower DECIMAL(10,2)
);

CREATE TABLE Trip (
	TripID INT IDENTITY(1,1) PRIMARY KEY,
	JetCode VARCHAR(20) FOREIGN KEY REFERENCES EJet(JetCode),
	LaunchDate DATE,
	ReturnDate DATE
);

CREATE TABLE ColonistTrip (
	ColonistID INT FOREIGN KEY REFERENCES Colonist(ColonistID),
	TripID INT FOREIGN KEY REFERENCES Trip(TripID),
	PRIMARY KEY (ColonistID,TripID)
);

CREATE TABLE Pilot (
	PilotID INT IDENTITY(1,1) PRIMARY KEY,
	Name VARCHAR(100),
	SpaceHours INT,
	Rank VARCHAR(50)
);

CREATE TABLE Qualification (
	QuaID INT IDENTITY(1,1) PRIMARY KEY,
	QuaName VARCHAR(100),
	Description VARCHAR(255)
);

CREATE TABLE PilotEJet (
	PilotID INT FOREIGN KEY REFERENCES Pilot(PilotID),
	JetCode VARCHAR(20) FOREIGN KEY REFERENCES EJet(JetCode),
	PRIMARY KEY (PilotID,JetCode)
);

CREATE TABLE PilotQualifications (
	PilotID INT FOREIGN KEY REFERENCES Pilot(PilotID),
	QuaID INT FOREIGN KEY REFERENCES Qualification(QuaID),
	PRIMARY KEY (PilotID,QuaID)
);


-- Insert data into tables
INSERT INTO Colonist VALUES (6,'Emma','Grace','Williams','1995-11-12','Female',0751236547,'Single','Scientist','No12, Flower Street, Colombo.');
INSERT INTO Colonist VALUES (7,'Daniel','Luke','Miller','1988-03-04','Male',0714589632,'Married','Engineer','No34, Railway Road, Kurunegala.');
INSERT INTO Colonist VALUES (8,'Sophia','Marie','Anderson','1999-09-22','Female',0723698745,'Single','Artist','No89, Lake View, Nuwara Eliya.');
INSERT INTO Colonist VALUES (9,'James','Oliver','Clark','1983-05-17','Male',0769874521,'Married','Lawyer','No56, Main Street, Jaffna.');
INSERT INTO Colonist VALUES (10,'Isabella','Rose','Martin','2001-01-29','Female',0741258963,'Single','Software Developer','No77, Station Road, Matara.');


INSERT INTO Dependent (ColonistID, Name, DOB, Gender, RelationshipToColonist)
VALUES 
(6, 'Liam Williams', '2018-03-22', 'Male', 'Son'),
(7, 'Sophia Miller', '2014-07-11', 'Female', 'Daughter'),
(8, 'Mark Anderson', '1996-04-05', 'Male', 'Spouse'),
(9, 'Ella Clark', '2012-09-19', 'Female', 'Daughter'),
(10, 'Henry Martin', '2020-12-02', 'Male', 'Son');


INSERT INTO House (LotNo, NoOfRooms, SquareFeet)
VALUES
(106, 2, 875.40),
(107, 4, 1600.80),
(108, 3, 1125.25),
(109, 5, 1985.90),
(110, 6, 2450.00);


INSERT INTO ColonistHouse (ColonistID, LotNo)
VALUES
(6, 106),
(7, 107),
(8, 108),
(9, 109),
(10, 110);


INSERT INTO Job (JobName, JobDescription)
VALUES
('Nurse', 'Assists doctors and provides healthcare to colonists'),
('Scientist', 'Conducts research and develops new technologies'),
('Builder', 'Constructs and maintains colony structures'),
('Chef', 'Prepares meals and manages the colony kitchen'),
('Security Officer', 'Ensures safety and protection of colonists and property');


INSERT INTO ColonistJob (ColonistID, JobID)
VALUES
(6, 6),  -- Colonist 6 is a Nurse
(7, 7),  -- Colonist 7 is a Scientist
(8, 8),  -- Colonist 8 is a Builder
(9, 9),  -- Colonist 9 is a Chef
(10, 10); -- Colonist 10 is a Security Officer


INSERT INTO EJet (JetCode, Type, Weight, PowerSource, PassengerSeats, NuclearEnginePower)
VALUES
('JET-F6', 'Mining Jet', 80000.00, 'Nuclear', 5, 1800.00),
('JET-G7', 'Medical Shuttle', 35000.40, 'Hybrid', 30, 500.00),
('JET-H8', 'Survey Drone', 12000.75, 'Solar', 0, 0.00),
('JET-I9', 'Passenger Cruiser', 60000.60, 'Hybrid', 200, 750.25),
('JET-J10', 'Defense Jet', 55000.20, 'Nuclear', 4, 1600.80);


INSERT INTO Trip (JetCode, LaunchDate, ReturnDate)
VALUES
('JET-F6', '2025-06-18', '2025-06-30'),
('JET-G7', '2025-07-05', '2025-07-15'),
('JET-H8', '2025-08-20', '2025-08-28'),
('JET-I9', '2025-09-10', '2025-09-25'),
('JET-J10', '2025-10-02', '2025-10-12');


INSERT INTO ColonistTrip (ColonistID, TripID)
VALUES
(6, 6),  -- Colonist 6 goes on Trip 6
(7, 7),  -- Colonist 7 goes on Trip 7
(8, 8),  -- Colonist 8 goes on Trip 8
(9, 9),  -- Colonist 9 goes on Trip 9
(10, 10); -- Colonist 10 goes on Trip 10


INSERT INTO Pilot (Name, SpaceHours, Rank)
VALUES
('Fiona Carter', 950, 'Senior Pilot'),
('George Wilson', 2000, 'Chief Commander'),
('Hannah Miller', 400, 'Junior Pilot'),
('Ian Thompson', 1300, 'Captain'),
('Julia Roberts', 700, 'Senior Pilot');


INSERT INTO Qualification (QuaName, Description)
VALUES
('Piloting Certification', 'Certified to pilot interstellar and planetary vehicles'),
('Robotics Handling', 'Trained in operating and maintaining space robotics systems'),
('Scientific Research', 'Qualified to conduct experiments in space environments'),
('Survival Training', 'Completed survival and emergency protocols for extraterrestrial missions'),
('Communication Systems', 'Expertise in space communication and signal management');


INSERT INTO PilotEJet (PilotID, JetCode)
VALUES
(6, 'JET-F6'),
(7, 'JET-G7'),
(8, 'JET-H8'),
(9, 'JET-I9'),
(10, 'JET-J10');


INSERT INTO PilotQualifications (PilotID, QuaID)
VALUES
(5, 1),  -- Pilot 5 has Astronaut Training
(6, 2),  -- Pilot 6 has Advanced Navigation
(7, 3),  -- Pilot 7 has Engineering Certification
(8, 4),  -- Pilot 8 has Medical Training
(9, 1),  -- Pilot 9 has Astronaut Training


--TASK 3 (b)
-- Create a new login for user1
CREATE LOGIN user1 WITH PASSWORD = 'User1@123';

-- Create a user inside the database for this login
USE ESpaceDB;
CREATE USER user1 FOR LOGIN user1;
GO


-- Grant full control to sa, including the ability to grant permissions to others
GRANT CONTROL ON DATABASE::ESpaceDB TO sa WITH GRANT OPTION;




USE ESpaceDB;
GO



-- List all users in the database
SELECT name, type_desc 
FROM sys.database_principals;


--TASK 3 (c)
USE ESpaceDB;
GO

GRANT CONTROL ON DATABASE::ESpaceDB TO sa WITH GRANT OPTION;


-- Grant SELECT permission to user1 on all tables in the database
USE ESpaceDB;
GO

-- Grant SELECT on each table individually, or use dynamic SQL for all tables
GRANT SELECT ON dbo.Job TO user1;  -- replace TableName with actual table names

-- Example for multiple tables
GRANT SELECT ON dbo.Colonist TO user1;
GRANT SELECT ON dbo.House TO user1;
GRANT SELECT ON dbo.Dependent TO user1;
-- Add other tables as needed



--TASK 3 (d)
-- Log in as user1
USE ESpaceDB;

EXECUTE AS USER ='user1';
BEGIN TRY

	BEGIN TRANSACTION;

	DELETE FROM dbo.Colonist
	WHERE ColonistID = 6;
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH
	PRINT 'Error occured:' + ERROR_MESSAGE();
	ROLLBACK TRANSACTION;
END CATCH

--Trying to delete a record as sa
USE ESpaceDB;

BEGIN TRANSACTION;

--deleting dependents of the colonist
DELETE FROM Dependent WHERE ColonistID = 8;

--Checking if it is deleted
SELECT * FROM Dependent WHERE ColonistID = 8;



--TASK 4
--Query 1
SELECT 
    c.ColonistID,
    c.FirstName AS ColonistName,
    d.Name AS DependentName,
    d.RelationshipToColonist
FROM Colonist c
LEFT JOIN Dependent d ON c.ColonistID = d.ColonistID
ORDER BY c.ColonistID;


--Query 2
SELECT 
    p.PilotID,
    p.Name AS PilotName,
    p.Rank,
    e.JetCode,
    e.Type AS JetType
FROM Pilot p
INNER JOIN PilotEJet pe ON p.PilotID = pe.PilotID
INNER JOIN EJet e ON pe.JetCode = e.JetCode
ORDER BY p.PilotID;


--Query 3
SELECT 
    p.PilotID,
    p.Name AS PilotName,
    q.QuaName,
    q.Description AS QualificationDescription
FROM Pilot p
LEFT JOIN PilotQualifications pq ON p.PilotID = pq.PilotID
LEFT JOIN Qualification q ON pq.QuaID = q.QuaID
ORDER BY p.PilotID;

