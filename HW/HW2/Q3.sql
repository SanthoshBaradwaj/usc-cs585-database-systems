-- Software Used: 
-- MySQL and MySQL Workbench-- 

use db_hw2;
select E.Employee_Floor_Number as Floor_No, T.TestResult as CovidTestResult, count(*) as Count from Employee E, Test T where E.EID=T.EID and T.TestResult="Positive" group by T.TestResult, E.Employee_Floor_Number order by Count desc limit 1;

-- Output
-- +----------+-----------------+-------+
-- | Floor_No | CovidTestResult | Count |
-- +----------+-----------------+-------+
-- |        1 | Positive        |     2 |
-- +----------+-----------------+-------+
-- 1 row in set (0.00 sec)