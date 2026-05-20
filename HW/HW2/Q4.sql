-- Software Used: 
-- MySQL and MySQL Workbench-- 

use db_hw2;
select count(*) as ScanCount from Scans where ScanDate between "2021-10-10" and "2021-10-15";

-- NUMBER OF SCANS:
-- +-----------+
-- | ScanCount |
-- +-----------+
-- |         9 |
-- +-----------+
-- 1 row in set (0.00 sec)

select count(*) as TestCount from Test where TestDate between "2021-05-10" and "2021-10-15" order by TestDate;

-- NUMBER OF TESTS:
-- +-----------+
-- | TestCount |
-- +-----------+
-- |         6 |
-- +-----------+

select count(*) as SelfReportedSymptomsCount from Symptoms where Symptom_Date_Reported between "2021-05-10" and "2021-10-15";


-- NUMBER OF SELF REPORTED EMPLOYEE COUNT : 
-- +---------------------------+
-- | SelfReportedSymptomsCount |
-- +---------------------------+
-- |                         7 |
-- +---------------------------+
-- 1 row in set (0.00 sec)

select count(*) as PositiveCasesCount from Test where TestResult = "Positive" and TestDate between "2020-02-03" and "2021-10-15";

-- NUMBER OF POSITIVE CASES: 
-- +--------------------+
-- | PositiveCasesCount |
-- +--------------------+
-- |                  4 |
-- +--------------------+
-- 1 row in set (0.00 sec)