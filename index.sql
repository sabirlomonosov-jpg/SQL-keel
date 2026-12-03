use AdventureWorksDW2019

-- 1.1
-- Kui tabel on olemas, kustutame selle, et alustada puhtalt lehelt
IF OBJECT_ID('tblEmployee') IS NOT NULL
    DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
    Id        int PRIMARY KEY,
    FirstName nvarchar(50),
    LastName  nvarchar(50),
    Salary    int,
    Gender    nvarchar(10),
    City      nvarchar(50)
);
GO

-- Id väärtused on meelega segamini (vaja klastreeritud indeksi teemas)
INSERT INTO tblEmployee VALUES (3, 'John',  'Menco',  4500, 'Male',   'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam',   'Grant',  2500, 'Male',   'London');
INSERT INTO tblEmployee VALUES (4, 'Sara',  'Lacy',   5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd',  'Wilson', 3100, 'Male',   'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam',   'Hart',   6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary',  'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben',   'Hoskins', 7000, 'Male',  'Tartu');
GO

SELECT * FROM tblEmployee;

-- 2.2
SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

-- 2.3
CREATE INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);

-- 2.4
EXECUTE sp_helpindex tblEmployee;

-- 2.5
-- DROP INDEX [tblEmployee.IX_tblEmployee_City_GUI];
-- teine kirjaviis:
DROP INDEX [tblEmployee.IX_tblEmployee_City_GUI] ON tblEmployee;

-- 2.7
SET NOCOUNT ON;
DECLARE @i int = 100;
WHILE @i < 20100
BEGIN
    INSERT INTO tblEmployee
    VALUES (@i, 'Nimi' + CAST(@i AS nvarchar(10)), 'Perenimi',
            1000 + (@i * 37) % 9000, 'Male', 'Linn');
    SET @i = @i + 1;
END;

SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 5010;

-- 3.8
EXECUTE sp_helpindex tblEmployee;
SELECT * FROM tblEmployee;

-- 3.9
CREATE CLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

-- 3.10
DROP INDEX tblEmployee.PK__tblEmplo__3214EC070EBFF89A;

-- 3.11
CREATE CLUSTERED INDEX IX_tblEmployee_Gender_Salary
ON tblEmployee (Gender DESC, Salary ASC);

SELECT * FROM tblEmployee;

-- 3.12
CREATE NONCLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

EXECUTE sp_helpindex tblEmployee;

-- 4.13
EXECUTE sp_helpindex tblEmployee;

-- 4.14
INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');

-- 4.15
INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'John', 'Menco',  2500, 'Male', 'London');

SELECT * FROM tblEmployee WHERE Id = 1;

-- 4.16
-- Eemalda kõigepealt harjutuses 15 lisatud duplikaadid
DELETE FROM tblEmployee WHERE Id = 1 AND LastName IN ('Sandoz', 'Menco');

CREATE UNIQUE NONCLUSTERED INDEX UIX_tblEmployee_FirstName_LastName
ON tblEmployee (FirstName, LastName);

-- 4.17
ALTER TABLE tblEmployee
ADD CONSTRAINT UQ_tblEmployee_City
UNIQUE NONCLUSTERED (City);

EXECUTE sp_helpconstraint tblEmployee;

-- 4.18
ALTER TABLE tblEmployee DROP CONSTRAINT UQ_tblEmployee_City;

CREATE UNIQUE INDEX IX_tblEmployee_City
ON tblEmployee (City)
WITH (IGNORE_DUP_KEY = ON);

INSERT INTO tblEmployee VALUES
    (20, 'Ann',  'Kask',  3000, 'Female', 'Pärnu'),
    (21, 'Mart', 'Tamm',  3200, 'Male',   'Tallinn'),
    (22, 'Liis', 'Saar',  3400, 'Female', 'Narva');

SELECT * FROM tblEmployee;
