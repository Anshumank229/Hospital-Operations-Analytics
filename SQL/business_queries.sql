SELECT COUNT(*) AS TotalPatients
FROM hospital_cleaned;


SELECT AVG(Age) AS AverageAge
FROM hospital_cleaned;

SELECT SUM(Billing_Amount) AS TotalRevenue
FROM hospital_cleaned;

SELECT AVG(Billing_Amount) AS AverageBilling
FROM hospital_cleaned;


SELECT
    Gender,
    COUNT(*) AS TotalPatients
FROM hospital_cleaned
GROUP BY Gender;



SELECT
    Blood_Type,
    COUNT(*) AS Patients
FROM hospital_cleaned
GROUP BY Blood_Type
ORDER BY Patients DESC;



SELECT
    Medical_Condition,
    COUNT(*) AS Patients
FROM hospital_cleaned
GROUP BY Medical_Condition
ORDER BY Patients DESC;



SELECT TOP 10
    Doctor,
    COUNT(*) AS Patients
FROM hospital_cleaned
GROUP BY Doctor
ORDER BY Patients DESC;



SELECT
    Insurance_Provider,
    COUNT(*) AS Patients
FROM hospital_cleaned
GROUP BY Insurance_Provider
ORDER BY Patients DESC;



SELECT
    Month,
    COUNT(*) AS Admissions
FROM hospital_cleaned
GROUP BY Month
ORDER BY Admissions DESC;