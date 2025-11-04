-- CREATE TABLE IF NOT EXISTS DEPARTMENT (
--     EMPLOYEE_ID TEXT,
--     NAME TEXT,
--     DEPARTMENT_ID TEXT,
--     MANAGER_ID TEXT,
--     SALARY REAL
-- );

-- INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY)
-- VALUES
-- ('100', 'STEVE KING', '90', '100', 24000),
-- ('102', 'RIKO SANO', '60', '100', 16000),
-- ('103', 'PARKER ZORA', '90', '102', 84000),
-- ('104', 'IMU HORK', '60', '103', 44000),
-- ('105', 'MELISSA MAGIC', '90', '100', 34000),
-- ('100', 'JACOB GUY', '60', '102', 23000),
-- ('100', 'THEO LEGEND', '90', '103', 55000);

SELECT * FROM DEPARTMENT;


-- 1111111Query to count the number of employees in each department
 SELECT department_id AS "Department Code",
       COUNT(*) AS "No of Employees"
FROM DEPARTMENT
GROUP BY department_id;

--222222 Query to sum the salary of each department  
 SELECT department_id, SUM(salary)  
 FROM DEPARTMENT  
 GROUP BY department_id;

---333333Query to count the number of employees and sum the salary in each department
SELECT department_id AS 'Department Code',
       COUNT(*) AS 'No of Employees',
       SUM(salary) AS 'Total Salary'
FROM DEPARTMENT
GROUP BY department_id;

--444444 Query to sum the salary of employees with a specific manager
SELECT department_id AS "Department Code",
SUM(salary) AS "Total Salary"
FROM DEPARTMENT
WHERE MANAGER_ID = '103'
GROUP BY department_id;

-- 5555Query to find departments with more than 2 employees
 SELECT department_id, COUNT(*) AS "No. of Employees"
FROM DEPARTMENT
 GROUP BY department_id
 HAVING COUNT(*) > 2;   

-- Select all departments with names starting with 'R'
SELECT *
FROM DEPARTMENT
WHERE NAME LIKE 'R%';

-- Sort departments by salary in ascending order
SELECT *
FROM DEPARTMENT
ORDER BY SALARY ASC;

