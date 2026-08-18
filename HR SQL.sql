CREATE DATABASE Hrdb;

USE Hrdb;

CREATE TABLE hr1
(
    Age INT,
    Attrition VARCHAR(30),
    BusinessTravel VARCHAR(30),
    DailyRate INT,
    Department VARCHAR(30),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(30),
    EmployeeCount INT,
    EmployeeNumber INT,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(30),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(70),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(50)
);


CREATE TABLE hr2
(
    `Employee ID` INT,
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(10),
    OverTime VARCHAR(10),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);


-- HR1 Import

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/HR_1.csv'
INTO TABLE hr1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- HR2 Import

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/HR_2.csv'
INTO TABLE hr2
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- View Data

SELECT * FROM hr1;

SELECT * FROM hr2;


-- KPI 1 Total Employees

SELECT COUNT(EmployeeNumber) AS Total_Employees
FROM hr1;


-- KPI 2 Employees Left Company

SELECT COUNT(EmployeeNumber) AS Employees_Left
FROM hr1
WHERE Attrition = 'Yes';


-- KPI 3 Attrition Rate

SELECT 
ROUND(
(
COUNT(CASE WHEN Attrition='Yes' THEN 1 END)
*100.0
)
/
COUNT(*)
,2
) AS Attrition_Rate
FROM hr1;


-- KPI 4 Department Wise Attrition Rate
SELECT 
Department,

COUNT(*) AS Total_Employees,

SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,

ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0
/
COUNT(*)
,2
) AS Attrition_Rate
FROM hr1
GROUP BY Department
order by Attrition_Rate desc;


-- KPI 5 Average Hourly Rate of Male Research Scientist

SELECT 
ROUND(AVG(HourlyRate),2) AS Average_Hourly_Rate

FROM hr1

WHERE Gender='Male'
AND JobRole='Research Scientist';


--  KPI 6 Attrition vs Monthly Income

SELECT 

h1.Attrition,

COUNT(*) AS Total_Employees,

ROUND(AVG(h2.MonthlyIncome),2) AS Avg_Monthly_Income

FROM hr1 h1

JOIN hr2 h2
ON h1.EmployeeNumber = h2.`Employee ID`

GROUP BY h1.Attrition;


--  KPI 7  Average Working Years by Department

SELECT 

h1.Department,

ROUND(AVG(h2.TotalWorkingYears),0) AS Avg_Working_Years

FROM hr1 h1

JOIN hr2 h2
ON h1.EmployeeNumber = h2.`Employee ID`

GROUP BY h1.Department

ORDER BY Avg_Working_Years DESC;



--  KPI 8 Job Role vs Work Life Balance

SELECT 

h1.JobRole,

ROUND(AVG(h2.WorkLifeBalance),2) AS Avg_WorkLifeBalance

FROM hr1 h1

JOIN hr2 h2
ON h1.EmployeeNumber = h2.`Employee ID`

GROUP BY h1.JobRole

ORDER BY Avg_WorkLifeBalance DESC;



-- KPI 9  Attrition vs Years Since Last Promotion

SELECT 
h2.YearsSinceLastPromotion,
COUNT(*) AS Total_Employees,
SUM(CASE WHEN h1.Attrition='Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
ROUND(
SUM(CASE WHEN h1.Attrition='Yes' THEN 1 ELSE 0 END)
*100.0
/
COUNT(*)
,2
) AS Attrition_Rate
FROM hr1 h1
JOIN hr2 h2
ON h1.EmployeeNumber = h2.`Employee ID`
GROUP BY h2.YearsSinceLastPromotion
ORDER BY h2.YearsSinceLastPromotion;










