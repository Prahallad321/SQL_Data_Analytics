CREATE TABLE Hospital_data (
    Hospital_Name VARCHAR(100),
    Location VARCHAR(100),
    Department VARCHAR(50),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Expenses NUMERIC(10,2)
);

SELECT*FROM Hospital_data;

--Q1: Write an SQL query to find the total number of patients across all hospitals.
SELECT SUM(Patients_Count) AS Total_Patients
FROM Hospital_data;

--Q2: Retrieve the average count of doctors available in each hospital.
SELECT Hospital_Name, AVG(Doctors_Count) AS Avg_Doctors
FROM Hospital_data
GROUP BY Hospital_Name;

--Q3:Find the top 3 hospital departments that have the highest number of patients.
SELECT  Department, SUM(Patients_Count) AS Total_Patients
FROM Hospital_data
GROUP BY Department
ORDER BY Total_Patients DESC
LIMIT 3;

--Q4 Identify the hospital that recorded the highest medical expenses.
SELECT Hospital_Name, MAX(Medical_Expenses) AS Max_Expenses
FROM Hospital_data
GROUP BY Hospital_Name
ORDER BY Max_Expenses DESC
LIMIT 1;

--Q5: Calculate the average medical expenses per day for each hospital
SELECT Hospital_Name,
       AVG(Medical_Expenses / (Discharge_Date - Admission_Date)) AS Avg_Daily_Expenses
FROM Hospital_data
WHERE Discharge_Date > Admission_Date
GROUP BY Hospital_Name;

--Q6 : Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.
SELECT Hospital_Name, Department,
       (Discharge_Date - Admission_Date) AS Stay_Duration
FROM Hospital_data
ORDER BY Stay_Duration DESC
LIMIT 2;

--Q7: Count the total number of patients treated in each city
SELECT Location AS City, SUM(Patients_Count) AS Total_Patients
FROM Hospital_data
GROUP BY Location;

--Q8: Calculate the average number of days patients spend in each department.
SELECT Department,
       AVG(Discharge_Date - Admission_Date) AS Avg_Stay_Days
FROM Hospital_data
GROUP BY Department;

--Q9:  Find the department with the least number of patients.
SELECT Department, SUM(Patients_Count) AS Total_Patients
FROM Hospital_data
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;

--Q10: Group the data by month and calculate the total medical expenses for each month.
SELECT DATE_TRUNC('month', Admission_Date) AS Month,
       SUM(Medical_Expenses) AS Total_Expenses
FROM Hospital_data
GROUP BY DATE_TRUNC('month', Admission_Date)
ORDER BY Month;


















