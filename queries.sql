-- Q1: Average age of employees who left vs stayed
SELECT Attrition, AVG(Age) AS avg_age
FROM hr_data
GROUP BY Attrition;

-- Q2: Attrition RATE by department (rate, not count)
SELECT Department,
    COUNT(*) AS total_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS total_left,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY Department;

-- Q3: Average salary of employees who left vs stayed
SELECT Attrition, AVG(MonthlyIncome) AS avg_income
FROM hr_data
GROUP BY Attrition;

-- Q4: Average years at company, left vs stayed
SELECT Attrition, AVG(YearsAtCompany) AS avg_years
FROM hr_data
GROUP BY Attrition;

-- Q5: Attrition RATE for overtime vs non-overtime
SELECT OverTime,
    COUNT(*) AS total_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS total_left,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY OverTime;
