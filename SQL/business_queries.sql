Total Patients

SELECT COUNT(*) AS TotalPatients
FROM HospitalData;



Average Age
SELECT AVG(Age) AS AverageAge
FROM HospitalData;


Youngest & Oldest Patient
SELECT SUM(Billing_Amount) AS TotalRevenue
FROM HospitalData;


Total Revenue
SELECT AVG(Billing_Amount) AS AverageBilling
FROM HospitalData;



Average Bill
SELECT
    AVG(Billing_Amount) AS AverageBill
FROM HospitalData;


Patient Demographics
Gender Distribution

SELECT
    Gender,
    COUNT(*) AS TotalPatients
FROM HospitalData
GROUP BY Gender
ORDER BY TotalPatients DESC;

Blood Group Distribution

SELECT
    Blood_Type,
    COUNT(*) AS TotalPatients
FROM HospitalData
GROUP BY Blood_Type
ORDER BY TotalPatients DESC;


Age Group Distribution
SELECT
    Age_Group,
    COUNT(*) AS TotalPatients
FROM HospitalData
GROUP BY Age_Group
ORDER BY TotalPatients DESC;


Medical Analysis

SELECT
    Medical_Condition,
    COUNT(*) AS Patients
FROM HospitalData
GROUP BY Medical_Condition
ORDER BY Patients DESC;


Top 10 Doctors
SELECT TOP 10
    Doctor,
    COUNT(*) AS Patients
FROM HospitalData
GROUP BY Doctor
ORDER BY Patients DESC;


Top Hospitals
SELECT TOP 10
    Hospital,
    COUNT(*) AS Patients
FROM HospitalData
GROUP BY Hospital
ORDER BY Patients DESC;



Financial Analysis
SELECT
    Insurance_Provider,
    SUM(Billing_Amount) AS Revenue
FROM HospitalData
GROUP BY Insurance_Provider
ORDER BY Revenue DESC;


Revenue by Admission Type
SELECT
    Admission_Type,
    SUM(Billing_Amount) AS Revenue
FROM HospitalData
GROUP BY Admission_Type
ORDER BY Revenue DESC;

Average Bill by Medical Condition
SELECT
    Medical_Condition,
    AVG(Billing_Amount) AS AverageBill
FROM HospitalData
GROUP BY Medical_Condition
ORDER BY AverageBill DESC;



Monthly Admissions
SELECT
    Month,
    COUNT(*) AS Admissions
FROM HospitalData
GROUP BY Month
ORDER BY Admissions DESC;

Year-wise Admissions

SELECT
    Year,
    COUNT(*) AS Admissions
FROM HospitalData
GROUP BY Year
ORDER BY Year;


Quarterly Admissions
SELECT
    Quarter,
    COUNT(*) AS Admissions
FROM HospitalData
GROUP BY Quarter
ORDER BY Quarter;


Average Billing by Doctor

SELECT
    Doctor,
    AVG(Billing_Amount) AS AverageBilling
FROM HospitalData
GROUP BY Doctor
ORDER BY AverageBilling DESC;

Top 10 Highest Revenue Doctors

SELECT TOP 10
    Doctor,
    SUM(Billing_Amount) AS TotalRevenue
FROM HospitalData
GROUP BY Doctor
ORDER BY TotalRevenue DESC;


Doctors Treating More Than 100 Patients
SELECT
    Doctor,
    COUNT(*) AS TotalPatients
FROM HospitalData
GROUP BY Doctor
HAVING COUNT(*) > 100
ORDER BY TotalPatients DESC;

Revenue by Hospital
SELECT
    Hospital,
    SUM(Billing_Amount) AS Revenue
FROM HospitalData
GROUP BY Hospital
ORDER BY Revenue DESC;

Top 10 Hospitals by Patient Count
SELECT TOP 10
    Hospital,
    COUNT(*) AS Patients
FROM HospitalData
GROUP BY Hospital
ORDER BY Patients DESC;


Average Length of Stay by Disease

SELECT
    Medical_Condition,
    AVG(Length_of_Stay) AS AvgStay
FROM HospitalData
GROUP BY Medical_Condition
ORDER BY AvgStay DESC;


Revenue by Medical Condition

SELECT
    Medical_Condition,
    SUM(Billing_Amount) AS Revenue
FROM HospitalData
GROUP BY Medical_Condition
ORDER BY Revenue DESC;


Admission Type Distribution

SELECT
    Admission_Type,
    COUNT(*) AS TotalPatients
FROM HospitalData
GROUP BY Admission_Type
ORDER BY TotalPatients DESC;


Average Stay by Admission Type
SELECT
    Admission_Type,
    AVG(Length_of_Stay) AS AvgStay
FROM HospitalData
GROUP BY Admission_Type
ORDER BY AvgStay DESC;

Most Prescribed Medicines
SELECT
    Medication,
    COUNT(*) AS Prescriptions
FROM HospitalData
GROUP BY Medication
ORDER BY Prescriptions DESC;

Revenue by Medication
SELECT
    Medication,
    SUM(Billing_Amount) AS Revenue
FROM HospitalData
GROUP BY Medication
ORDER BY Revenue DESC;


Test Result Distribution
SELECT
    Test_Results,
    COUNT(*) AS Patients
FROM HospitalData
GROUP BY Test_Results
ORDER BY Patients DESC;


Average Billing by Test Result
SELECT
    Test_Results,
    AVG(Billing_Amount) AS AvgBill
FROM HospitalData
GROUP BY Test_Results
ORDER BY AvgBill DESC;