USE HospitalAnalytics;
GO

CREATE TABLE HospitalData (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    Gender NVARCHAR(20),
    BloodType NVARCHAR(20),
    MedicalCondition NVARCHAR(100),

    DateOfAdmission DATE,
    Doctor NVARCHAR(100),
    Hospital NVARCHAR(150),

    InsuranceProvider NVARCHAR(100),

    BillingAmount DECIMAL(10,2),

    RoomNumber INT,

    AdmissionType NVARCHAR(50),

    DischargeDate DATE,

    Medication NVARCHAR(100),

    TestResults NVARCHAR(50),

    LengthOfStay INT,

    Month NVARCHAR(20),

    Year INT,

    Quarter INT,

    AgeGroup NVARCHAR(30)
);
GO


SELECT *
FROM INFORMATION_SCHEMA.TABLES;


SELECT TOP 20 *
FROM HospitalData;


SELECT * 
FROM INFORMATION_SCHEMA.TABLES;


SELECT TOP 20 * 
FROM dbo.hospital_cleaned;

SELECT TOP 20 *
FROM hospital_cleaned;

