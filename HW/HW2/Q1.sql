-- MYSQL and MYSQL Workbench Software installed in local computer --

create database db_hw2;
use db_hw2; 
create table Employee(
    EID int primary key not null,
    Employee_FirstName varchar(40) not null,
	Employee_LastName varchar(40) not null,
    Employee_Office_Number int not null,
    Employee_Floor_Number int not null,
    Employee_MTN varchar(10) not null,
    Employee_Email_Address nvarchar(50) not null,
    check (Employee_MTN regexp '[0-9]{10}' and LEN(Employee_MTN)=10),
	check (Employee_Floor_Number>0 and Employee_Floor_NumberM<=10)
);


create table Meeting(
    MeetingID int not null,
    EID int,
    Meeting_Room_Number int,
    Meeting_Floor_Number int,
    Meeting_Start_Time int check (Meeting_Start_Time>=8 and Meeting_Start_Time<=18),
    Meeting_End_Time int check(Meeting_End_Time-Meeting_Start_Time=1),
    Meeting_Room_BookingInfo nvarchar(255),
    foreign key (EID) references Employee(EID),
	primary key(MeetingID, EID)
);

create table NotificationSystem(
    NotifID int not null,
    EID int not null, 
    NotifDate date not null, check (ISDATE(NotifDate)=1),
    NotifType varchar(100) not null check(NotifType="Optional" or NotifType="Mandatory"),
    NotifMsg nvarchar(255) not null,
    NotifLevel varchar(100) not null check(NotifType="Warn" or NotifType="Critical"),
    foreign key(EID) references Employee(EID),
    primary key(NotifID, EID)
);


create table Symptoms(
	Symptom_UUID int primary key not null,
    EID int , 
    Symptom_Date_Reported date not null, check (ISDATE(NotifDate)=1),
    SymptomID int not null check(SymptomLevel in (1,2,3,4,5)),
    foreign key(EID) references Employee(EID)
);
create table Scans(
    ScanID int primary key,
    EID int,
    ScanDate date not null, check (ISDATE(ScanDate)=1),
    ScanTime int not null check(ScanTime>=0 and ScanTime<=23),
    ScanLocation varchar(100) not null,
    Temperature int not null,
    foreign key(EID) references Employee(EID)
);

create table Test(
    TestID int primary key not null,
    TestLocation varchar(100) check(TestLocation in ("Company", "Hospital", "Clinic","Rural_HealthCentre", "Miscl")),
    TestDate date not null, check (ISDATE(TestDate)=1),
    TestTime int not null,
    EID int,
    TestResult varchar(100) not null check(TestResult in ("Positive", 'Negative')),
    foreign key(EID) references Employee(EID)
);

create table Cases(
    CaseID int primary key not null,
    Resolution varchar(15) check(Resolution in ("B2W", "LeftCompany", "Dead")),
    CaseDate date not null, check (ISDATE(CaseDate)=1),
    EID int,
    foreign key(EID) references Employee(EID)
);
create table HealthStatus(
    StatusID int primary key not null,
    StatusCode varchar(100) check(StatusCode in ("Sick", "Well", "Hospitalized")),
    StatusDate date not null, check (ISDATE(StatusDate)=1),
    EID int,
    foreign key(EID) references Employee(EID)
);

insert into Employee values(1, "Santhosh" ,"Baradwaj V R", 1, 1, "2134319834", "vaduvurr@usc.edu");
insert into Employee values(2, "Aditya", "Kathera", 1, 1, "2132756657", "koushikm@usc.edu");
insert into Employee values(3, "Gokulnath", "Gopinath", 1, 2, "2134319835", "gokkull@usc.edu");
insert into Employee values(4, "Yogesh", "Ram", 1, 2, "2136181381", "yogeshra@usc.edu");
insert into Employee values(5, "Praveen", "Gowtham", 1, 3, "2135512134", "gowthpra@usc.edu");
insert into Employee values(6, "Gautham", "Saravanan", 1, 3, "9200000353", "gowthamsar@usc.edu");
insert into Employee values(7, "Samrudha", "Chari", 1, 4, "9020369956", "charisam@usc.edu");
insert into Employee values(8, "Ajith", "Kumar", 1, 4, "9566041065", "kajith@usc.edu");
insert into Employee values(9, "Sowmya","Kovur", 1, 5, "9444953487", "sowmya@usc.edu");
insert into Employee values(10, "Keertana","VR", 1, 5, "9444953486", "keertana@usc.edu");


insert into Meeting values(1, 1, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(1, 2, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(1, 3, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(1, 4, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(1, 5, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(1, 6, 1, 2, 9, 10,"General Board Meeting - Booked by Santhosh");
insert into Meeting values(2, 1, 4, 5, 10, 11, "Sprint Planning Meeting - Booked by Praveen");
insert into Meeting values(2, 3, 4, 5, 10, 11, "Sprint Planning Meeting - Booked by Praveen");
insert into Meeting values(2, 8, 4, 5, 10, 11, "Sprint Planning Meeting - Booked by Praveen");
insert into Meeting values(2, 9, 4, 5, 10, 11, "Sprint Planning Meeting - Booked by Praveen");
insert into Meeting values(2, 10, 4, 5, 10, 11, "Sprint Planning Meeting - Booked by Praveen");
insert into Meeting values(2, 7, 4, 5, 10, 11, "Review Session - Booked by Samrudha");
insert into Meeting values(3, 1, 5, 6, 18, 19, "Review Session - Booked by Samrudha");
insert into Meeting values(3, 7, 5, 6, 18, 19, "Review Session - Booked by Samrudha");
insert into Meeting values(3, 10, 5, 6, 18, 19, "Review Session - Booked by Samrudha");
insert into Meeting values(3, 8, 5, 6, 18, 19, "Review Session - Booked by Samrudha");
insert into Meeting values(4, 6, 10, 3, 19, 20, "Fun Activity - Booked by Yogesh");
insert into Meeting values(4, 3, 10, 3, 19, 20, "Fun Activity - Booked by Yogesh");


insert into NotificationSystem values(1, 1, "2021-07-20", "Mandatory" , "back to work" , "Warn");
insert into NotificationSystem values(2, 3, "2021-07-01", "Optional", "left the company", "Warn");
insert into NotificationSystem values(3, 4, "2021-06-23", "Mandatory", "deceased" , "Critical");
insert into NotificationSystem values(4, 5, "2021-03-13", "Optional","left the company", "Warn");
insert into NotificationSystem values(5, 7, "2021-04-01", "Mandatory" , "back to work" , "Warn");
insert into NotificationSystem values(6, 9, "2021-01-02", "Mandatory" , "back to work" , "Warn");
insert into NotificationSystem values(7, 2, "2021-01-01", "Mandatory" , "back to work" , "Critical");

insert into Symptoms values(1, 1, "2021-07-13", 5);
insert into Symptoms values(2, 3, "2021-07-13", 2);
insert into Symptoms values(3, 2, "2020-04-10", 1);
insert into Symptoms values(4, 2, "2020-06-10", 5);
insert into Symptoms values(5, 8, "2021-05-10", 4);
insert into Symptoms values(6, 4, "2020-08-25", 1);
insert into Symptoms values(7, 5, "2020-11-03", 3);
insert into Symptoms values(8, 5, "2021-04-30", 2);
insert into Symptoms values(9, 1, "2021-06-27", 1);
insert into Symptoms values(10, 2, "2021-05-10", 3);
insert into Symptoms values(11, 7, "2021-04-13", 4);
insert into Symptoms values(12, 9, "2021-08-19", 4);
insert into Symptoms values(13, 10, "2021-03-25", 5);
insert into Symptoms values(14, 1, "2021-06-11", 5);

insert into Scans values(1, 1, "2021-10-10", 8, "Office Main Entrance", 97);
insert into Scans values(2, 10, "2021-10-12", 9, "Office Main Entrance", 97);
insert into Scans values(3, 3, "2021-10-15", 8, "Office Main Entrance", 99);
insert into Scans values(4, 6, "2021-10-13", 10, "Office East Entrance", 99);
insert into Scans values(5, 2, "2021-10-12", 8, "Office North Entrance", 96);
insert into Scans values(6, 9, "2021-10-13", 9, "Office West Entrance", 96);
insert into Scans values(7, 7, "2021-10-12", 11, "Office South Entrance", 98);
insert into Scans values(8, 5, "2021-10-12", 9, "Office Parking Entrance 1", 97);
insert into Scans values(9, 4, "2021-10-14", 8, "Office Parking Entrance 1", 97);
insert into Scans values(10, 8, "2021-10-17", 9, "Office East Entrance", 100);

insert into Test values(1, "Company", "2021-02-03", 10, 1, "Positive");
insert into Test values(2, "Hospital", "2021-05-11", 18, 2, "Positive");
insert into Test values(3, "Clinic", "2021-01-15", 8, 4, "Positive");
insert into Test values(4, "Rural_HealthCentre", "2020-07-30", 14, 5, "Positive");
insert into Test values(5, "Hospital", "2021-12-12", 14, 6, "Negative");
insert into Test values(6, "Miscl", "2021-08-14", 14, 9, "Negative");
insert into Test values(7, "Rural_HealthCentre", "2021-10-14", 11, 7, "Negative");
insert into Test values(8, "Hospital", "2021-10-13", 14, 10, "Negative");
insert into Test values(9, "Hospital", "2021-10-07", 14, 8, "Negative");
insert into Test values(10, "Company", "2021-09-28", 15, 3, "Postive");

insert into Cases values(1, "B2W","2021-05-03",1);
insert into Cases values(2, "LeftCompany","2021-06-12",2);
insert into Cases values(3, "Dead","2021-07-21",4);
insert into Cases values(4, "B2W","2021-08-29",7);
insert into Cases values(5, "B2W","2021-08-29",9);

insert into HealthStatus values(1, "Sick","2021-06-11",1);
insert into HealthStatus values(2, "Well","2021-09-18",4);
insert into HealthStatus values(3, "Hospitalized","2021-03-04",3);
insert into HealthStatus values(4, "Well","2021-10-17",9);
insert into HealthStatus values(5, "Sick","2021-05-17",7);