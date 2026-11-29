--"What is the average monthly income across each Department?
SELECT DEPARTMENT, ROUND(AVG(ha.MonthlyIncome),2) AS AVERAGE_MONTHLYINCOME FROM HR_Analytics ha 
GROUP BY DEPARTMENT;
--"How many employees work in each Job Role?"
SELECT JOBROLE, COUNT(*) AS EMPLOYEE_COUNT
FROM HR_Analytics ha 
GROUP BY JOBROLE 
ORDER BY EMPLOYEE_COUNT DESC;
--"How many employees left the company (Attrition = 'Yes') in each Department?"
SELECT DEPARTMENT, COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY DEPARTMENT;
--"How many employees who left the company (Attrition = 'Yes') were working OverTime vs Not working OverTime?"
SELECT OVERTIME, COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY OVERTIME;
--"What is the average Monthly Income of employees who left (Attrition = 'Yes') vs those who stayed (Attrition = 'No')?"
SELECT ATTRITION, ROUND(AVG(MONTHLYINCOME),2) AS AVERAGE_MONTHLYINCOME
FROM HR_Analytics ha 
GROUP BY ATTRITION;
--"How many employees left the company (Attrition = 'Yes') across different Job Satisfaction levels (1 to 4)?"
SELECT JOBSATISFACTION, COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha
WHERE ATTRITION = 'Yes'
GROUP BY JOBSATISFACTION 
ORDER BY JOBSATISFACTION DESC;
--"What is the Attrition count across different Age Groups?"
SELECT AGEGROUP, COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY AGEGROUP 
ORDER BY AGEGROUP DESC;
--"Which Job Roles have the highest number of employees leaving the company (Attrition = 'Yes')?"
SELECT JOBROLE, COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY JOBROLE 
ORDER BY ATTRITION_COUNT DESC;
--"What is the Attrition count based on Gender?
SELECT GENDER, COUNT(*) ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY GENDER 
ORDER BY ATTRITION_COUNT DESC;
--"What is the minimum, maximum, and average Monthly Income for each Job Role?"
SELECT JOBROLE,
MIN(MONTHLYINCOME) AS MIN_SALARY,
MAX(MONTHLYINCOME) AS MAX_SALARY,
ROUND(AVG(MONTHLYINCOME),2) AS AVG_SALARY
FROM HR_Analytics ha 
GROUP BY JOBROLE 
ORDER BY AVG_SALARY DESC;
--"Which Job Roles have an average Monthly Income greater than 7,000?"
SELECT JOBROLE,
ROUND(AVG(MONTHLYINCOME),2) AS AVG_SALARY
FROM HR_Analytics ha 
GROUP BY JOBROLE
HAVING AVG(MONTHLYINCOME) > 7000
ORDER BY AVG_SALARY DESC;
--"Show the top 10 highest-paid employees who still left the company (Attrition = 'Yes') along with their Department, Job Role, and Years at Company."
SELECT EMPID, DEPARTMENT, JOBROLE, MONTHLYINCOME, YEARSATCOMPANY
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
ORDER BY MONTHLYINCOME DESC LIMIT 10;
--"Which employees working OverTime (OverTime = 'Yes') and earning less than 3,000 left the company (Attrition = 'Yes')?"
SELECT EMPID, DEPARTMENT, JOBROLE, MONTHLYINCOME, JOBSATISFACTION
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
AND OVERTIME = 'Yes'
AND MONTHLYINCOME < 3000
ORDER BY MONTHLYINCOME;
--"How many employees have worked at the company for 5 to 10 years (YearsAtCompany between 5 and 10) and left (Attrition = 'Yes')?"
SELECT DEPARTMENT, 
COUNT(*) AS MID_TENURE_ATTRITON
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
AND YEARSATCOMPANY BETWEEN 5 AND 10
GROUP BY DEPARTMENT;
--"Categorize employees into Salary Bands ('Low', 'Medium', 'High') using CASE WHEN and see how many left in each band."
SELECT 
CASE 
	WHEN MONTHLYINCOME < 4000 THEN 'LOW SALARY'
	WHEN MONTHLYINCOME BETWEEN 4000 AND 8000 THEN 'MEDIUM SALARY'
	ELSE 'HIGH SALARY'
END AS SALARY_BAND,
COUNT(*) AS ATTRITION_COUNT
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
GROUP BY SALARY_BAND 
ORDER BY ATTRITION_COUNT DESC;
--"What is the Attrition Rate (%) for each Department?"
SELECT 
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM HR_Analytics
GROUP BY Department
ORDER BY Attrition_Rate_Pct DESC;
--"Which employees are earning MORE than the overall company average Monthly Income, yet still left the company (Attrition = 'Yes')?"
SELECT EMPID, DEPARTMENT, JOBROLE, MONTHLYINCOME, YEARSSINCELASTPROMOTION 
FROM HR_Analytics ha 
WHERE ATTRITION = 'Yes'
AND MONTHLYINCOME > (SELECT AVG(MONTHLYINCOME) FROM HR_Analytics)
ORDER BY MONTHLYINCOME DESC;
--"Using a CTE (WITH clause), find the top 2 highest-paid employees in each Department."
WITH RankedSalaries AS (
    SELECT 
        EmpID,
        Department,
        JobRole,
        MonthlyIncome,
        DENSE_RANK() OVER (PARTITION BY Department ORDER BY MonthlyIncome DESC) AS Salary_Rank
    FROM HR_Analytics
)
SELECT * 
FROM RankedSalaries
WHERE Salary_Rank <= 2;
-- "How does Business Travel frequency impact employee Attrition?"
SELECT 
    BusinessTravel,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM HR_Analytics ha
GROUP BY BusinessTravel
ORDER BY Attrition_Rate_Pct DESC;
-- "What is the average Years Since Last Promotion by Department and Attrition status?"
SELECT 
    Department,
    Attrition,
    ROUND(AVG(YearsSinceLastPromotion), 2) AS Avg_Years_Since_Promotion,
    COUNT(*) AS Employee_Count
FROM HR_Analytics ha
GROUP BY Department, Attrition
ORDER BY Department, Attrition DESC;