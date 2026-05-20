-- Software Used: 
-- MySQL and MySQL Workbench-- 

use db_hw2; 
select SymptomID, count(SymptomID) as SymptomID_TotalCount from Symptoms group by SymptomID order by SymptomID_TotalCount desc limit 1;

-- Output-- 
-- +-----------+----------------------+
-- | SymptomID | SymptomID_TotalCount |
-- +-----------+----------------------+
-- |         5 |                    4 |
-- +-----------+----------------------+
-- 1 row in set (0.00 sec)