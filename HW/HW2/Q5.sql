-- Software Used: 
-- MySQL and MySQL Workbench-- 
use db_hw2;
select distinct(m.MeetingID) as MeetingIDs_With_All_3Managers from (select MeetingID, EID from Meeting) m
where not exists (select e.EID from (select EID from Employee where EID in (1,2,3)) e 
where e.EID not in (select f.EID from (select MeetingID, EID from Meeting) f
where f.MeetingID=m.MeetingID));