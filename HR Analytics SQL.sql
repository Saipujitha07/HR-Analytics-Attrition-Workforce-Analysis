USE hr_analysis;

drop table hr_data;

CREATE TABLE hr_data (
    EmployeeNumber INT,
    Age INT,
    Attrition VARCHAR(10),
    AttritionCount INT,
    BusinessTravel VARCHAR(50),
    Department VARCHAR(50),
    DistanceFromHome INT,
    EducationField VARCHAR(50),
    Gender VARCHAR(10),
    HourlyRate INT,
    JobRole VARCHAR(50),
    JobSatisfactionRating INT,
    WorkLifeBalanceRating INT,
    PerformanceRating INT,
    MaritalStatus VARCHAR(20),
    MonthlyIncome INT,
    OverTime VARCHAR(10),
    PercentSalaryHike INT,
    YearsAtCompany INT,
    YearsSinceLastPromotion INT,
    AgeGroup VARCHAR(20),
    AttritionFlag INT
);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\cleaned_hr.csv'
INTO TABLE hr_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

ALTER TABLE hr_data 
MODIFY EmployeeNumber VARCHAR(20);

select * from hr_data;

-- Total Employees & Attrition
SELECT 
    COUNT(*) AS total_employees,
    SUM(AttritionFlag) AS total_attrition
FROM hr_data;

-- Attrition by Gender & Age Group
SELECT 
    Gender,
    AgeGroup,
    SUM(AttritionFlag) AS attrition_count
FROM hr_data
GROUP BY Gender, AgeGroup;

-- Attrition by Department
SELECT 
    Department,
    SUM(AttritionFlag) AS attrition_count
FROM hr_data
GROUP BY Department;

-- Job Role vs Performance
SELECT 
    JobRole,
    PerformanceRating,
    COUNT(*) AS employee_count
FROM hr_data
GROUP BY JobRole, PerformanceRating;

-- Avg Hourly Rate by Department
SELECT 
    Department,
    AVG(HourlyRate) AS avg_hourly_rate
FROM hr_data
GROUP BY Department;

-- Avg Monthly Income
SELECT 
    JobRole,
    Gender,
    AVG(MonthlyIncome) AS avg_income
FROM hr_data
GROUP BY JobRole, Gender;

-- Salary Hike vs Attrition
SELECT 
    PercentSalaryHike,
    AVG(AttritionFlag) AS attrition_rate
FROM hr_data
GROUP BY PercentSalaryHike;

-- Top 10 Highest Paid Employees
SELECT 
    EmployeeNumber,
    MonthlyIncome
FROM hr_data
ORDER BY MonthlyIncome DESC
LIMIT 10;