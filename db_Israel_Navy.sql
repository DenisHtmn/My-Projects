--*** This database show operational activity of Israel Navy, including information about active vessels  ***

create database db_Israel_Navy_DEMO
go
use db_Israel_Navy_DEMO


--*** The TypeID table is designed to create a classification of different types of vessels in the database ***

create table TypeID (TypeID int constraint tp_id primary key, 
					 TypeOfVessel varchar(20) constraint tp_of_ves not null)


--*** A Class table includes technical information about the types of ships in the navy.
--	  This table linked with TypeID table by column TypeID ***

create table Class (Class nvarchar(50) constraint cls primary key,
				    TypeID int not null constraint cl_tp_id foreign key references TypeID,
					Tonnage int not null,
					BuildShipYard varchar (30),
					BuildCountry varchar (20))


--*** The Active_Vessels table, which contains the name and other information about each ship in the Navy. 
--    This table is linked to other tables - Class by column Class and  TypeID by column TypeID ***

create table Active_Vessels ( [Name] nvarchar(20) constraint nm primary key,
							  Class nvarchar(50) not null constraint av_cls foreign key references Class,
							  TypeID int not null constraint av_tp_id foreign key references TypeID,
							  Unit nvarchar(20) not null,
							  Commissioned datetime not null)


--*** The Activity_Type table contains a description of the operational activity topics and an ID for each type  ***

create table Activity_Type (MissionID int constraint msn_id primary key,
							[Description] nvarchar(100) not null)


--***  The Operational_Activities table shows fleet operations over a period of several months by vessel. 
--	   This table linked with tables Active_Vessels by column Name and table Sctivity_Type by column MissionID ***

create table Operational_Activities (OperationID int identity(1,1) constraint act_id primary key,
								   [Name] nvarchar(20) not null constraint oa_nm foreign key references Active_Vessels,
								   MissionID int not null constraint oa_msn_id foreign key references Activity_Type,
								   StartTime datetime not null,
								   EndTime datetime null)


--***  Next comes filling the tables with data. Begining with TypeID table  ***

insert TypeID  (TypeID,TypeOfVessel) values (1,'Submarine')
insert TypeID   values (2,'Corvette')
insert TypeID   values (3,'Missile boat')
insert TypeID   values (4,'Patrol craft')
insert TypeID   values (5,'Support vessel LSV')


--***  Next comes the Activity_Type table. In the table you can see a certain "key" for reading other tables. 
--     For example, the Haifa base has the number 100, so all missions that start with 1** start from the Haifa base, 
--     missions from the Ashdod base have the number 2**, and missions from the Eilat base have the number 3**        ***

insert Activity_Type (MissionID,Description) values (55,'Training')
insert Activity_Type values(66,'Repair')
insert Activity_Type values(100,'Haifa base') 
insert Activity_Type values(111,'Patrol Lebanon border')
insert Activity_Type values(122,'North border alarm')
insert Activity_Type values(132,'Mideterian Sea border patrol North') 
insert Activity_Type values(133,'Mideterian Sea border patrol South')
insert Activity_Type values(145,'Tamar gaz field protection')
insert Activity_Type values(146,'Karish gaz field protection')
insert Activity_Type values(147,'Tanin gaz field protection')
insert Activity_Type values(148,'Leviathan gaz field protection')
insert Activity_Type values(166,'Intelligence operation')
insert Activity_Type values(177,'Special operation')
insert Activity_Type values(188,'Missile interception readiness')
insert Activity_Type values(197,'Mediterian Sea submarine mission')
insert Activity_Type values(198,'Red Sea submarine mission')
insert Activity_Type values(199,'Indian Ocean submarine mission')
insert Activity_Type values(200,'Ashdod base')
insert Activity_Type values(211,'Patrol Gaza border')
insert Activity_Type values(222,'Gaza border alarm')
insert Activity_Type values(266,'Intelligence operation')
insert Activity_Type values(277,'Special operation')
insert Activity_Type values(300,'Eilat base')
insert Activity_Type values(311,'Patrol Akaba Gulf')
insert Activity_Type values(322,'Akaba Gulf alarm')
insert Activity_Type values(333,'Red Sea Protection')
insert Activity_Type values(366,'Intelligence operation')
insert Activity_Type values(377,'Special operation')
insert Activity_Type values(999,'The entire fleet is on combat alarm')


--***  The following table is a class giving technical information about a vessel in the fleet ***

insert Class (Class,TypeID,Tonnage,BuildShipYard,BuildCountry) values ('Dolphin I',1,1640,'Howaldtswerke-Deutsche Werft','Germany')
insert Class values('Dolphin II',1,2440,'Howaldtswerke-Deutsche Werft','Germany')
insert Class values('Saar-6',2	,1990,'TKMS','Germany')
insert Class values('Saar-5',2	,1075,'Northrop Grumman Ship Sistems','USA')
insert Class values('Saar-4.5',3,500,'Israel Shipyards','Israel')
insert Class values('Shaldag',4,58,'Israel Shipyards','Israel')
insert Class values('Dvora',4,55,'IAI-Ramta','Israel')
insert Class values('General Frank S. Besson class',5,4199,	'Ingalls Shipbuilding','USA')


--***  The following table is Active_Vessels - the list of all vessels  ***

insert Active_Vessels (Name,Class,TypeID,Unit,Commissioned) values ('Dolphin','Dolphin I',1,'Shayetet 7','1999')
insert Active_Vessels values('Leviathan','Dolphin I',1,'Shayetet 7','1999')
insert Active_Vessels values('Tkuma','Dolphin I',1,'Shayetet 7','2000')
insert Active_Vessels values('Tanin','Dolphin II',1,'Shayetet 7','2014')
insert Active_Vessels values('Rahav','Dolphin II',1,'Shayetet 7','2016')
insert Active_Vessels values('Dracon','Dolphin II',1,'Shayetet 7','2024')
insert Active_Vessels values('Magen','Saar-6',2,'Shayetet 3','2020')
insert Active_Vessels values('Oz','Saar-6',2,'Shayetet 3','2021')
insert Active_Vessels values('Atzmaut','Saar-6',2,'Shayetet 3','2021')
insert Active_Vessels values('Nitzahon','Saar-6',2,'Shayetet 3','2021')
insert Active_Vessels values('Eilat','Saar-5',2,'Shayetet 3','1994')
insert Active_Vessels values('Lahav','Saar-5',2,'Shayetet 3','1995')
insert Active_Vessels values('Hanit','Saar-5',2,'Shayetet 3','1995')
insert Active_Vessels values('Sufa','Saar-4.5',3,'Shayetet 3','2003')
insert Active_Vessels values('Romah','Saar-4.5',3,'Shayetet 3','1981')
insert Active_Vessels values('Keshet','Saar-4.5',3,'Shayetet 3','1982')
insert Active_Vessels values('Herev','Saar-4.5',3,'Shayetet 3','2002')
insert Active_Vessels values('Tarshish','Saar-4.5',3,'Shayetet 3','1995')
insert Active_Vessels values('Yaffo','Saar-4.5',3,'Shayetet 3','1998')
insert Active_Vessels values('Kidon','Saar-4.5',3,'Shayetet 3','1994')
insert Active_Vessels values('Hetz','Saar-4.5',3,'Shayetet 3','1991')
insert Active_Vessels values('Sdg-21','Shaldag',4,'Palga 916','1989')
insert Active_Vessels values('Sdg-22','Shaldag',4,'Palga 916','1989')
insert Active_Vessels values('Sdg-23','Shaldag',4,'Palga 916','1989')
insert Active_Vessels values('Sdg-24','Shaldag',4,'Palga 916','1990')
insert Active_Vessels values('Sdg-25','Shaldag',4,'Palga 916','1990')
insert Active_Vessels values('Sdg-26','Shaldag',4,'Palga 914','1990')
insert Active_Vessels values('Sdg-27','Shaldag',4,'Palga 914','1991')
insert Active_Vessels values('Dv-30','Dvora',4,'Palga 916','1988')
insert Active_Vessels values('Dv-31','Dvora',4,'Palga 915','1988')
insert Active_Vessels values('Dv-32','Dvora',4,'Palga 914','1988')
insert Active_Vessels values('Dv-33','Dvora',4,'Palga 916','1988')
insert Active_Vessels values('Dv-34','Dvora',4,'Palga 915','1996')
insert Active_Vessels values('Dv-35','Dvora',4,'Palga 914','1996')
insert Active_Vessels values('Dv-36','Dvora',4,'Palga 916','1998')
insert Active_Vessels values('Dv-37','Dvora',4,'Palga 914','1998')
insert Active_Vessels values('Dv-38','Dvora',4,'Palga 915','1998')
insert Active_Vessels values('Dv-39','Dvora',4,'Palga 914','1999')
insert Active_Vessels values('Dv-40','Dvora',4,'Palga 916','1999')
insert Active_Vessels values('Dv-41','Dvora',4,'Palga 914','2004')
insert Active_Vessels values('Dv-42','Dvora',4,'Palga 914','2004')
insert Active_Vessels values('Dv-43','Dvora',4,'Palga 914','2004')
insert Active_Vessels values('Dv-44','Dvora',4,'Palga 914','2004')
insert Active_Vessels values('Dv-45','Dvora',4,'Palga 916','2004')
insert Active_Vessels values('Dv-46','Dvora',4,'Palga 914','2004')
insert Active_Vessels values('Dv-47','Dvora',4,'Palga 915','2004')
insert Active_Vessels values('Dv-48','Dvora',4,'Palga 915','2004')
insert Active_Vessels values('Nahshon','General Frank S. Besson class',5,'Shayetet 11','2024')
insert Active_Vessels values('Komemiyut','General Frank S. Besson class',5,'Shayetet 11','2024')


--***  The following table is Operational_Activities that show operations during last months of 2024 and begining of 2025  ***
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-01-01 00:00:00', '2024-01-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 122, '2024-01-02 00:00:00', '2024-01-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-01-01 00:00:00', '2024-01-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 222, '2024-01-03 00:00:00', '2024-01-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 55, '2024-01-02 00:00:00', '2024-01-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-01-02 00:00:00', '2024-01-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 55, '2024-01-02 00:00:00', '2024-01-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 66, '2024-01-03 00:00:00', '2024-01-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-01-03 00:00:00', '2024-01-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 166, '2024-01-02 00:00:00', '2024-01-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 277, '2024-01-04 00:00:00', '2024-01-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-01-03 00:00:00', '2024-01-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 55, '2024-01-04 00:00:00', '2024-01-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 211, '2024-01-04 00:00:00', '2024-01-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 66, '2024-01-05 00:00:00', '2024-01-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-01-05 00:00:00', '2024-01-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Komemiyut', 55, '2024-01-06 00:00:00', '2024-01-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-01-07 00:00:00', '2024-01-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-01-08 00:00:00', '2024-01-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-01-11 00:00:00', '2024-01-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-01-09 00:00:00', '2024-01-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nahshon', 55, '2024-01-10 00:00:00', '2024-01-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 122, '2024-01-13 00:00:00', '2024-01-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tanin', 55, '2024-01-01 00:00:00', '2024-01-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 66, '2024-01-11 00:00:00', '2024-01-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 322, '2024-01-14 00:00:00', '2024-01-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 146, '2024-01-01 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 132, '2024-01-03 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 147, '2024-01-07 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-01-11 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-01-11 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-01-15 00:00:00', '2024-01-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 145, '2024-01-02 00:00:00', '2024-01-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 133, '2024-01-04 00:00:00', '2024-01-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-01-13 00:00:00', '2024-01-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 55, '2024-01-14 00:00:00', '2024-01-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 66, '2024-01-15 00:00:00', '2024-01-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 66, '2024-01-05 00:00:00', '2024-01-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-01-18 00:00:00', '2024-01-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-01-15 00:00:00', '2024-01-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-01-15 00:00:00', '2024-01-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 148, '2024-01-01 00:00:00', '2024-01-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-01-16 00:00:00', '2024-01-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 66, '2024-01-19 00:00:00', '2024-01-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-01-19 00:00:00', '2024-01-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-01-19 00:00:00', '2024-01-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-01-20 00:00:00', '2024-01-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 122, '2024-01-24 00:00:00', '2024-01-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 366, '2024-01-11 00:00:00', '2024-01-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 55, '2024-01-20 00:00:00', '2024-01-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-01-22 00:00:00', '2024-01-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-01-23 00:00:00', '2024-01-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-01-23 00:00:00', '2024-01-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-01-26 00:00:00', '2024-01-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 222, '2024-01-26 00:00:00', '2024-01-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 55, '2024-01-24 00:00:00', '2024-01-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-01-25 00:00:00', '2024-01-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-01-28 00:00:00', '2024-01-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 146, '2024-01-16 00:00:00', '2024-01-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-01-26 00:00:00', '2024-01-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-01-26 00:00:00', '2024-01-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 377, '2024-01-06 00:00:00', '2024-01-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 133, '2024-01-17 00:00:00', '2024-01-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-01-28 00:00:00', '2024-01-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 132, '2024-01-16 00:00:00', '2024-02-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 66, '2024-01-18 00:00:00', '2024-02-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 66, '2024-01-29 00:00:00', '2024-02-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-02-01 00:00:00', '2024-02-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-01-30 00:00:00', '2024-02-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-01-30 00:00:00', '2024-02-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 147, '2024-01-16 00:00:00', '2024-02-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-01-31 00:00:00', '2024-02-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 55, '2024-02-01 00:00:00', '2024-02-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 122, '2024-02-04 00:00:00', '2024-02-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 145, '2024-01-17 00:00:00', '2024-02-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 55, '2024-02-02 00:00:00', '2024-02-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 55, '2024-02-02 00:00:00', '2024-02-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 148, '2024-01-21 00:00:00', '2024-02-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 66, '2024-02-01 00:00:00', '2024-02-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-02-02 00:00:00', '2024-02-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-02-03 00:00:00', '2024-02-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 55, '2024-02-04 00:00:00', '2024-02-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-02-04 00:00:00', '2024-02-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 55, '2024-02-02 00:00:00', '2024-02-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 66, '2024-02-02 00:00:00', '2024-02-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Leviathan', 366, '2024-01-03 00:00:00', '2024-02-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-02-06 00:00:00', '2024-02-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-02-06 00:00:00', '2024-02-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-02-07 00:00:00', '2024-02-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-02-12 00:00:00', '2024-02-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-02-09 00:00:00', '2024-02-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-02-10 00:00:00', '2024-02-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 55, '2024-02-10 00:00:00', '2024-02-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-02-11 00:00:00', '2024-02-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 146, '2024-01-31 00:00:00', '2024-02-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 132, '2024-02-02 00:00:00', '2024-02-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 66, '2024-02-11 00:00:00', '2024-02-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-02-13 00:00:00', '2024-02-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 55, '2024-02-15 00:00:00', '2024-02-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 66, '2024-02-07 00:00:00', '2024-02-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-02-14 00:00:00', '2024-02-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-02-15 00:00:00', '2024-02-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-02-18 00:00:00', '2024-02-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-02-16 00:00:00', '2024-02-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 66, '2024-02-18 00:00:00', '2024-02-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-02-19 00:00:00', '2024-02-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-02-19 00:00:00', '2024-02-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 322, '2024-02-19 00:00:00', '2024-02-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 145, '2024-02-06 00:00:00', '2024-02-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 133, '2024-02-01 00:00:00', '2024-02-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 55, '2024-02-14 00:00:00', '2024-02-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-02-18 00:00:00', '2024-02-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-02-18 00:00:00', '2024-02-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 266, '2024-02-20 00:00:00', '2024-02-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-02-22 00:00:00', '2024-02-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-02-19 00:00:00', '2024-02-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 147, '2024-02-05 00:00:00', '2024-02-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-02-21 00:00:00', '2024-02-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 222, '2024-02-24 00:00:00', '2024-02-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-02-21 00:00:00', '2024-02-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 148, '2024-02-07 00:00:00', '2024-02-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 211, '2024-02-23 00:00:00', '2024-02-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-02-26 00:00:00', '2024-02-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-02-24 00:00:00', '2024-02-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-02-25 00:00:00', '2024-02-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-02-26 00:00:00', '2024-02-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-02-28 00:00:00', '2024-03-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-02-29 00:00:00', '2024-03-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-02-29 00:00:00', '2024-03-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-03-04 00:00:00', '2024-03-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 132, '2024-02-17 00:00:00', '2024-03-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 146, '2024-02-17 00:00:00', '2024-03-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 55, '2024-03-02 00:00:00', '2024-03-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 66, '2024-03-03 00:00:00', '2024-03-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 66, '2024-01-10 00:00:00', '2024-03-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-03-02 00:00:00', '2024-03-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 122, '2024-03-06 00:00:00', '2024-03-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-03-03 00:00:00', '2024-03-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 55, '2024-03-04 00:00:00', '2024-03-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 322, '2024-03-07 00:00:00', '2024-03-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 66, '2024-02-22 00:00:00', '2024-03-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-03-04 00:00:00', '2024-03-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-03-08 00:00:00', '2024-03-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 133, '2024-02-22 00:00:00', '2024-03-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-03-06 00:00:00', '2024-03-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 145, '2024-02-21 00:00:00', '2024-03-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-03-07 00:00:00', '2024-03-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Leviathan', 55, '2024-02-26 00:00:00', '2024-03-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-03-08 00:00:00', '2024-03-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-03-11 00:00:00', '2024-03-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-03-11 00:00:00', '2024-03-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 148, '2024-02-27 00:00:00', '2024-03-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-03-09 00:00:00', '2024-03-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-03-10 00:00:00', '2024-03-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-03-13 00:00:00', '2024-03-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 66, '2024-02-25 00:00:00', '2024-03-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-03-11 00:00:00', '2024-03-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 122, '2024-03-14 00:00:00', '2024-03-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 366, '2024-02-28 00:00:00', '2024-03-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 122, '2024-03-15 00:00:00', '2024-03-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 147, '2024-02-25 00:00:00', '2024-03-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tanin', 55, '2024-03-02 00:00:00', '2024-03-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-03-13 00:00:00', '2024-03-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 55, '2024-03-14 00:00:00', '2024-03-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-03-13 00:00:00', '2024-03-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-03-14 00:00:00', '2024-03-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 122, '2024-03-18 00:00:00', '2024-03-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 146, '2024-03-06 00:00:00', '2024-03-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 66, '2024-03-15 00:00:00', '2024-03-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-03-16 00:00:00', '2024-03-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-03-19 00:00:00', '2024-03-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 122, '2024-03-20 00:00:00', '2024-03-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 122, '2024-03-20 00:00:00', '2024-03-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-03-17 00:00:00', '2024-03-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-03-17 00:00:00', '2024-03-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 66, '2024-02-07 00:00:00', '2024-03-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-03-19 00:00:00', '2024-03-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-03-22 00:00:00', '2024-03-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 132, '2024-03-06 00:00:00', '2024-03-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-03-21 00:00:00', '2024-03-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-03-21 00:00:00', '2024-03-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 148, '2024-03-13 00:00:00', '2024-03-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-03-22 00:00:00', '2024-03-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-03-26 00:00:00', '2024-03-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 133, '2024-03-10 00:00:00', '2024-03-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-03-25 00:00:00', '2024-03-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-03-25 00:00:00', '2024-03-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 266, '2024-03-27 00:00:00', '2024-03-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 145, '2024-03-11 00:00:00', '2024-03-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 66, '2024-03-19 00:00:00', '2024-03-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-03-26 00:00:00', '2024-03-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 147, '2024-03-17 00:00:00', '2024-03-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-03-28 00:00:00', '2024-03-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 366, '2024-03-05 00:00:00', '2024-04-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-03-28 00:00:00', '2024-04-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 146, '2024-03-20 00:00:00', '2024-04-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-03-30 00:00:00', '2024-04-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-03-31 00:00:00', '2024-04-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-04-01 00:00:00', '2024-04-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 266, '2024-04-01 00:00:00', '2024-04-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-04-03 00:00:00', '2024-04-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-04-03 00:00:00', '2024-04-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-04-07 00:00:00', '2024-04-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-04-04 00:00:00', '2024-04-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 132, '2024-03-26 00:00:00', '2024-04-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-04-09 00:00:00', '2024-04-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-04-06 00:00:00', '2024-04-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-04-07 00:00:00', '2024-04-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-04-08 00:00:00', '2024-04-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-04-11 00:00:00', '2024-04-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 133, '2024-03-29 00:00:00', '2024-04-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 145, '2024-03-31 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-04-10 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 188, '2024-04-13 00:00:00', '2024-04-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 148, '2024-03-27 00:00:00', '2024-04-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 147, '2024-04-01 00:00:00', '2024-04-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-04-10 00:00:00', '2024-04-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-04-11 00:00:00', '2024-04-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 122, '2024-04-14 00:00:00', '2024-04-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 55, '2024-04-08 00:00:00', '2024-04-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 66, '2024-04-13 00:00:00', '2024-04-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-04-15 00:00:00', '2024-04-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-04-15 00:00:00', '2024-04-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 66, '2024-03-10 00:00:00', '2024-04-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-04-13 00:00:00', '2024-04-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-04-17 00:00:00', '2024-04-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-04-14 00:00:00', '2024-04-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-04-14 00:00:00', '2024-04-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 366, '2024-04-07 00:00:00', '2024-04-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Komemiyut', 55, '2024-04-16 00:00:00', '2024-04-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-04-19 00:00:00', '2024-04-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-04-20 00:00:00', '2024-04-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-04-17 00:00:00', '2024-04-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-04-18 00:00:00', '2024-04-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-04-18 00:00:00', '2024-04-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 146, '2024-04-04 00:00:00', '2024-04-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 55, '2024-04-12 00:00:00', '2024-04-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 322, '2024-04-23 00:00:00', '2024-04-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nahshon', 55, '2024-04-21 00:00:00', '2024-04-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-04-21 00:00:00', '2024-04-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-04-21 00:00:00', '2024-04-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-04-21 00:00:00', '2024-04-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 177, '2024-04-24 00:00:00', '2024-04-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tanin', 366, '2024-04-07 00:00:00', '2024-04-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 133, '2024-04-13 00:00:00', '2024-04-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 132, '2024-04-10 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 145, '2024-04-14 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-04-24 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-04-25 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-04-25 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 322, '2024-04-28 00:00:00', '2024-04-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 148, '2024-04-15 00:00:00', '2024-05-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-04-28 00:00:00', '2024-05-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-04-28 00:00:00', '2024-05-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-04-28 00:00:00', '2024-05-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 147, '2024-04-15 00:00:00', '2024-05-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-05-01 00:00:00', '2024-05-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 55, '2024-05-02 00:00:00', '2024-05-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 166, '2024-05-02 00:00:00', '2024-05-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-05-02 00:00:00', '2024-05-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-05-02 00:00:00', '2024-05-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 55, '2024-05-02 00:00:00', '2024-05-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 122, '2024-05-06 00:00:00', '2024-05-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-05-06 00:00:00', '2024-05-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 55, '2024-05-01 00:00:00', '2024-05-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 322, '2024-05-07 00:00:00', '2024-05-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-05-04 00:00:00', '2024-05-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-05-08 00:00:00', '2024-05-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 146, '2024-04-23 00:00:00', '2024-05-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Leviathan', 55, '2024-04-27 00:00:00', '2024-05-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-05-05 00:00:00', '2024-05-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-05-05 00:00:00', '2024-05-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-05-09 00:00:00', '2024-05-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-05-08 00:00:00', '2024-05-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-05-09 00:00:00', '2024-05-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 55, '2024-05-08 00:00:00', '2024-05-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-05-09 00:00:00', '2024-05-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 133, '2024-04-28 00:00:00', '2024-05-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 66, '2024-04-24 00:00:00', '2024-05-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 132, '2024-04-29 00:00:00', '2024-05-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 66, '2024-03-14 00:00:00', '2024-05-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-05-12 00:00:00', '2024-05-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-05-12 00:00:00', '2024-05-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-05-13 00:00:00', '2024-05-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 145, '2024-04-29 00:00:00', '2024-05-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 122, '2024-05-18 00:00:00', '2024-05-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-05-16 00:00:00', '2024-05-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 122, '2024-05-19 00:00:00', '2024-05-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 148, '2024-05-02 00:00:00', '2024-05-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 211, '2024-05-16 00:00:00', '2024-05-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-05-17 00:00:00', '2024-05-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 122, '2024-05-20 00:00:00', '2024-05-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-05-20 00:00:00', '2024-05-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 333, '2024-01-08 00:00:00', '2024-05-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 66, '2024-05-17 00:00:00', '2024-05-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 147, '2024-05-04 00:00:00', '2024-05-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-05-22 00:00:00', '2024-05-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-05-22 00:00:00', '2024-05-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-05-19 00:00:00', '2024-05-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-05-20 00:00:00', '2024-05-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-05-20 00:00:00', '2024-05-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-05-23 00:00:00', '2024-05-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 322, '2024-05-26 00:00:00', '2024-05-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 146, '2024-05-10 00:00:00', '2024-05-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-05-23 00:00:00', '2024-05-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-05-24 00:00:00', '2024-05-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 122, '2024-05-28 00:00:00', '2024-05-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-05-26 00:00:00', '2024-05-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-05-27 00:00:00', '2024-05-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-05-27 00:00:00', '2024-05-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 55, '2024-05-28 00:00:00', '2024-05-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-06-01 00:00:00', '2024-06-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 145, '2024-05-19 00:00:00', '2024-06-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 66, '2024-05-23 00:00:00', '2024-06-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-05-30 00:00:00', '2024-06-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 66, '2024-06-01 00:00:00', '2024-06-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-05-30 00:00:00', '2024-06-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-05-30 00:00:00', '2024-06-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 133, '2024-05-15 00:00:00', '2024-06-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 133, '2024-05-15 00:00:00', '2024-06-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Leviathan', 66, '2024-05-11 00:00:00', '2024-06-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 132, '2024-05-16 00:00:00', '2024-06-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-06-02 00:00:00', '2024-06-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 55, '2024-06-01 00:00:00', '2024-06-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-06-03 00:00:00', '2024-06-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-06-03 00:00:00', '2024-06-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 66, '2024-06-04 00:00:00', '2024-06-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-06-05 00:00:00', '2024-06-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 197, '2024-01-12 00:00:00', '2024-06-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 148, '2024-05-21 00:00:00', '2024-06-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 66, '2024-06-08 00:00:00', '2024-06-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-06-07 00:00:00', '2024-06-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 147, '2024-05-23 00:00:00', '2024-06-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-06-07 00:00:00', '2024-06-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-06-08 00:00:00', '2024-06-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dolphin', 199, '2024-01-07 00:00:00', '2024-06-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 146, '2024-05-28 00:00:00', '2024-06-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-06-10 00:00:00', '2024-06-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-06-11 00:00:00', '2024-06-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 55, '2024-06-12 00:00:00', '2024-06-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 66, '2024-05-07 00:00:00', '2024-06-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-06-11 00:00:00', '2024-06-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 122, '2024-06-15 00:00:00', '2024-06-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 66, '2024-06-07 00:00:00', '2024-06-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 211, '2024-06-13 00:00:00', '2024-06-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-06-14 00:00:00', '2024-06-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-06-17 00:00:00', '2024-06-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 66, '2024-06-15 00:00:00', '2024-06-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 66, '2024-06-09 00:00:00', '2024-06-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-06-15 00:00:00', '2024-06-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-06-19 00:00:00', '2024-06-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tanin', 66, '2024-05-04 00:00:00', '2024-06-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 66, '2024-05-07 00:00:00', '2024-06-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 133, '2024-06-05 00:00:00', '2024-06-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-06-17 00:00:00', '2024-06-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-06-17 00:00:00', '2024-06-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 145, '2024-06-03 00:00:00', '2024-06-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-06-19 00:00:00', '2024-06-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-06-22 00:00:00', '2024-06-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 132, '2024-06-06 00:00:00', '2024-06-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-06-20 00:00:00', '2024-06-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 122, '2024-06-23 00:00:00', '2024-06-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 198, '2024-01-01 00:00:00', '2024-06-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-06-20 00:00:00', '2024-06-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 147, '2024-06-12 00:00:00', '2024-06-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-06-25 00:00:00', '2024-06-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-06-22 00:00:00', '2024-06-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-06-23 00:00:00', '2024-06-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 66, '2024-06-24 00:00:00', '2024-06-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-06-24 00:00:00', '2024-06-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-06-27 00:00:00', '2024-06-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 122, '2024-06-28 00:00:00', '2024-06-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 322, '2024-06-28 00:00:00', '2024-06-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 148, '2024-06-10 00:00:00', '2024-06-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-06-26 00:00:00', '2024-06-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 177, '2024-06-19 00:00:00', '2024-06-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-06-27 00:00:00', '2024-06-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 146, '2024-06-14 00:00:00', '2024-07-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-06-27 00:00:00', '2024-07-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 55, '2024-06-20 00:00:00', '2024-07-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 122, '2024-07-02 00:00:00', '2024-07-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 166, '2024-06-29 00:00:00', '2024-07-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-06-29 00:00:00', '2024-07-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-06-30 00:00:00', '2024-07-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-07-01 00:00:00', '2024-07-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 122, '2024-07-04 00:00:00', '2024-07-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-07-03 00:00:00', '2024-07-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 322, '2024-07-06 00:00:00', '2024-07-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 133, '2024-06-21 00:00:00', '2024-07-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-07-03 00:00:00', '2024-07-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-07-04 00:00:00', '2024-07-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 55, '2024-06-03 00:00:00', '2024-07-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 132, '2024-06-24 00:00:00', '2024-07-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-07-06 00:00:00', '2024-07-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-07-07 00:00:00', '2024-07-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-07-07 00:00:00', '2024-07-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 145, '2024-06-23 00:00:00', '2024-07-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dolphin', 55, '2024-06-29 00:00:00', '2024-07-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-07-09 00:00:00', '2024-07-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 122, '2024-07-12 00:00:00', '2024-07-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-07-12 00:00:00', '2024-07-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 147, '2024-06-26 00:00:00', '2024-07-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-07-10 00:00:00', '2024-07-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-07-13 00:00:00', '2024-07-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-07-10 00:00:00', '2024-07-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 55, '2024-07-11 00:00:00', '2024-07-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 55, '2024-07-12 00:00:00', '2024-07-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 146, '2024-07-02 00:00:00', '2024-07-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-07-12 00:00:00', '2024-07-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-07-13 00:00:00', '2024-07-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 55, '2024-07-14 00:00:00', '2024-07-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-07-14 00:00:00', '2024-07-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-07-16 00:00:00', '2024-07-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-07-16 00:00:00', '2024-07-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 148, '2024-06-30 00:00:00', '2024-07-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 177, '2024-07-17 00:00:00', '2024-07-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 66, '2024-07-18 00:00:00', '2024-07-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-07-17 00:00:00', '2024-07-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-07-21 00:00:00', '2024-07-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 66, '2024-07-19 00:00:00', '2024-07-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-07-19 00:00:00', '2024-07-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-07-19 00:00:00', '2024-07-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-07-22 00:00:00', '2024-07-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 132, '2024-07-10 00:00:00', '2024-07-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-07-23 00:00:00', '2024-07-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-07-21 00:00:00', '2024-07-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-07-22 00:00:00', '2024-07-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-07-22 00:00:00', '2024-07-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 322, '2024-07-25 00:00:00', '2024-07-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 133, '2024-07-08 00:00:00', '2024-07-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 55, '2024-07-12 00:00:00', '2024-07-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 55, '2024-07-23 00:00:00', '2024-07-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-07-26 00:00:00', '2024-07-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 147, '2024-07-14 00:00:00', '2024-07-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-07-24 00:00:00', '2024-07-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-07-25 00:00:00', '2024-07-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 66, '2024-07-27 00:00:00', '2024-07-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-07-25 00:00:00', '2024-07-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 66, '2024-06-05 00:00:00', '2024-07-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-07-28 00:00:00', '2024-07-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-07-28 00:00:00', '2024-08-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 145, '2024-07-13 00:00:00', '2024-08-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-07-29 00:00:00', '2024-08-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 146, '2024-07-16 00:00:00', '2024-08-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-07-31 00:00:00', '2024-08-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-08-01 00:00:00', '2024-08-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 122, '2024-08-04 00:00:00', '2024-08-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 322, '2024-08-05 00:00:00', '2024-08-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-08-02 00:00:00', '2024-08-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-08-06 00:00:00', '2024-08-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-08-04 00:00:00', '2024-08-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-08-04 00:00:00', '2024-08-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 133, '2024-07-27 00:00:00', '2024-08-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-08-06 00:00:00', '2024-08-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 122, '2024-08-09 00:00:00', '2024-08-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 148, '2024-07-21 00:00:00', '2024-08-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 147, '2024-07-28 00:00:00', '2024-08-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-08-07 00:00:00', '2024-08-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-08-08 00:00:00', '2024-08-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-08-11 00:00:00', '2024-08-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 132, '2024-07-24 00:00:00', '2024-08-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-08-09 00:00:00', '2024-08-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-08-11 00:00:00', '2024-08-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-08-11 00:00:00', '2024-08-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 66, '2024-08-09 00:00:00', '2024-08-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-08-15 00:00:00', '2024-08-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-08-13 00:00:00', '2024-08-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 145, '2024-08-03 00:00:00', '2024-08-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-08-14 00:00:00', '2024-08-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-08-14 00:00:00', '2024-08-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-08-18 00:00:00', '2024-08-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-08-16 00:00:00', '2024-08-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-08-17 00:00:00', '2024-08-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-08-18 00:00:00', '2024-08-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-08-20 00:00:00', '2024-08-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 146, '2024-08-05 00:00:00', '2024-08-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-08-20 00:00:00', '2024-08-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-08-24 00:00:00', '2024-08-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-08-21 00:00:00', '2024-08-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 322, '2024-08-25 00:00:00', '2024-08-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 147, '2024-08-12 00:00:00', '2024-08-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 55, '2024-08-21 00:00:00', '2024-08-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-08-23 00:00:00', '2024-08-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-08-24 00:00:00', '2024-08-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-08-27 00:00:00', '2024-08-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 133, '2024-08-10 00:00:00', '2024-08-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 132, '2024-08-14 00:00:00', '2024-08-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-08-25 00:00:00', '2024-08-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 148, '2024-08-11 00:00:00', '2024-08-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-08-27 00:00:00', '2024-08-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-08-27 00:00:00', '2024-08-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-08-29 00:00:00', '2024-09-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 145, '2024-08-18 00:00:00', '2024-09-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 55, '2024-08-17 00:00:00', '2024-09-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-08-30 00:00:00', '2024-09-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-08-31 00:00:00', '2024-09-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 55, '2024-09-01 00:00:00', '2024-09-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-09-01 00:00:00', '2024-09-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 122, '2024-09-05 00:00:00', '2024-09-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-09-05 00:00:00', '2024-09-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 66, '2024-08-27 00:00:00', '2024-09-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-09-03 00:00:00', '2024-09-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-09-04 00:00:00', '2024-09-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-09-07 00:00:00', '2024-09-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 55, '2024-09-03 00:00:00', '2024-09-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-09-04 00:00:00', '2024-09-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 146, '2024-08-25 00:00:00', '2024-09-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-09-06 00:00:00', '2024-09-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dolphin', 55, '2024-09-02 00:00:00', '2024-09-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 122, '2024-09-10 00:00:00', '2024-09-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 147, '2024-08-27 00:00:00', '2024-09-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 211, '2024-09-07 00:00:00', '2024-09-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-09-08 00:00:00', '2024-09-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-09-11 00:00:00', '2024-09-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-09-09 00:00:00', '2024-09-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 277, '2024-09-11 00:00:00', '2024-09-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-09-13 00:00:00', '2024-09-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 66, '2024-09-09 00:00:00', '2024-09-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-09-11 00:00:00', '2024-09-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-09-14 00:00:00', '2024-09-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 148, '2024-08-31 00:00:00', '2024-09-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-09-11 00:00:00', '2024-09-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-09-12 00:00:00', '2024-09-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 322, '2024-09-16 00:00:00', '2024-09-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 55, '2024-09-14 00:00:00', '2024-09-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-09-17 00:00:00', '2024-09-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 132, '2024-08-30 00:00:00', '2024-09-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 55, '2024-09-03 00:00:00', '2024-09-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 145, '2024-09-03 00:00:00', '2024-09-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-09-14 00:00:00', '2024-09-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 133, '2024-08-30 00:00:00', '2024-09-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-09-15 00:00:00', '2024-09-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-09-16 00:00:00', '2024-09-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 122, '2024-09-19 00:00:00', '2024-09-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-09-20 00:00:00', '2024-09-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-09-18 00:00:00', '2024-09-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 66, '2024-09-08 00:00:00', '2024-09-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 277, '2024-09-15 00:00:00', '2024-09-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 322, '2024-09-22 00:00:00', '2024-09-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 211, '2024-09-19 00:00:00', '2024-09-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-09-19 00:00:00', '2024-09-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 111, '2024-09-21 00:00:00', '2024-09-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 147, '2024-09-12 00:00:00', '2024-09-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 122, '2024-09-26 00:00:00', '2024-09-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 146, '2024-09-10 00:00:00', '2024-09-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 66, '2024-09-19 00:00:00', '2024-09-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-09-23 00:00:00', '2024-09-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-09-23 00:00:00', '2024-09-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-09-24 00:00:00', '2024-09-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 66, '2024-09-06 00:00:00', '2024-09-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 148, '2024-09-16 00:00:00', '2024-09-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-09-27 00:00:00', '2024-09-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 66, '2024-09-12 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-09-27 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-09-28 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 188, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 188, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 188, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 188, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 188, '2024-10-01 00:00:00', '2024-10-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 66, '2024-09-20 00:00:00', '2024-10-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 266, '2024-10-01 00:00:00', '2024-10-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-09-30 00:00:00', '2024-10-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-10-01 00:00:00', '2024-10-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 277, '2024-10-02 00:00:00', '2024-10-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 122, '2024-10-04 00:00:00', '2024-10-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 145, '2024-09-19 00:00:00', '2024-10-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-10-01 00:00:00', '2024-10-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 55, '2024-10-02 00:00:00', '2024-10-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-10-05 00:00:00', '2024-10-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 55, '2024-10-03 00:00:00', '2024-10-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-10-06 00:00:00', '2024-10-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 222, '2024-10-06 00:00:00', '2024-10-06 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 333, '2024-05-22 00:00:00', '2024-10-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 66, '2024-08-03 00:00:00', '2024-10-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 133, '2024-09-20 00:00:00', '2024-10-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 322, '2024-10-07 00:00:00', '2024-10-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-10-04 00:00:00', '2024-10-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 211, '2024-10-04 00:00:00', '2024-10-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-10-05 00:00:00', '2024-10-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 132, '2024-09-19 00:00:00', '2024-10-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 147, '2024-09-26 00:00:00', '2024-10-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 66, '2024-10-07 00:00:00', '2024-10-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 66, '2024-10-08 00:00:00', '2024-10-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 122, '2024-10-10 00:00:00', '2024-10-10 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-10-08 00:00:00', '2024-10-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-10-08 00:00:00', '2024-10-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 277, '2024-10-10 00:00:00', '2024-10-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-10-08 00:00:00', '2024-10-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 322, '2024-10-12 00:00:00', '2024-10-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 148, '2024-10-01 00:00:00', '2024-10-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-10-11 00:00:00', '2024-10-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-10-11 00:00:00', '2024-10-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 222, '2024-10-14 00:00:00', '2024-10-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-10-12 00:00:00', '2024-10-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 146, '2024-09-28 00:00:00', '2024-10-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-10-14 00:00:00', '2024-10-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-10-14 00:00:00', '2024-10-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 122, '2024-10-18 00:00:00', '2024-10-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 166, '2024-10-06 00:00:00', '2024-10-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 55, '2024-10-13 00:00:00', '2024-10-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-10-15 00:00:00', '2024-10-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 55, '2024-10-16 00:00:00', '2024-10-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 66, '2024-10-18 00:00:00', '2024-10-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 145, '2024-10-06 00:00:00', '2024-10-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 133, '2024-10-08 00:00:00', '2024-10-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 55, '2024-10-18 00:00:00', '2024-10-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 66, '2024-10-15 00:00:00', '2024-10-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-10-18 00:00:00', '2024-10-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-10-18 00:00:00', '2024-10-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 222, '2024-10-22 00:00:00', '2024-10-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-10-19 00:00:00', '2024-10-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 147, '2024-10-10 00:00:00', '2024-10-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 66, '2024-10-22 00:00:00', '2024-10-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 132, '2024-10-10 00:00:00', '2024-10-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 66, '2024-10-20 00:00:00', '2024-10-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-10-22 00:00:00', '2024-10-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-10-22 00:00:00', '2024-10-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-10-26 00:00:00', '2024-10-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dolphin', 166, '2024-10-07 00:00:00', '2024-10-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-10-23 00:00:00', '2024-10-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-10-25 00:00:00', '2024-10-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 146, '2024-10-17 00:00:00', '2024-10-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-10-26 00:00:00', '2024-10-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-10-27 00:00:00', '2024-10-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 148, '2024-10-15 00:00:00', '2024-10-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-10-28 00:00:00', '2024-11-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 177, '2024-09-30 00:00:00', '2024-11-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 66, '2024-10-01 00:00:00', '2024-11-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 111, '2024-10-30 00:00:00', '2024-11-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-11-02 00:00:00', '2024-11-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-10-30 00:00:00', '2024-11-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 366, '2024-10-15 00:00:00', '2024-11-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 66, '2024-11-02 00:00:00', '2024-11-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 133, '2024-10-22 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-11-01 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 166, '2024-11-02 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-11-02 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-11-05 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 222, '2024-11-05 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 322, '2024-11-05 00:00:00', '2024-11-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-11-03 00:00:00', '2024-11-07 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 66, '2024-11-03 00:00:00', '2024-11-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 211, '2024-11-05 00:00:00', '2024-11-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 147, '2024-10-25 00:00:00', '2024-11-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-11-05 00:00:00', '2024-11-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 145, '2024-10-22 00:00:00', '2024-11-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 132, '2024-10-26 00:00:00', '2024-11-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-31', 311, '2024-11-07 00:00:00', '2024-11-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Yaffo', 177, '2024-11-09 00:00:00', '2024-11-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 66, '2024-11-05 00:00:00', '2024-11-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-11-08 00:00:00', '2024-11-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-11-09 00:00:00', '2024-11-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 122, '2024-11-12 00:00:00', '2024-11-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 222, '2024-11-12 00:00:00', '2024-11-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 146, '2024-10-31 00:00:00', '2024-11-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-11-13 00:00:00', '2024-11-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 222, '2024-11-14 00:00:00', '2024-11-14 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-11-11 00:00:00', '2024-11-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-11-12 00:00:00', '2024-11-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 111, '2024-11-12 00:00:00', '2024-11-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 148, '2024-11-01 00:00:00', '2024-11-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 177, '2024-11-07 00:00:00', '2024-11-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 55, '2024-11-13 00:00:00', '2024-11-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 222, '2024-11-17 00:00:00', '2024-11-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-11-15 00:00:00', '2024-11-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-30', 222, '2024-11-18 00:00:00', '2024-11-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-11-15 00:00:00', '2024-11-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 66, '2024-11-17 00:00:00', '2024-11-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 66, '2024-11-17 00:00:00', '2024-11-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-11-19 00:00:00', '2024-11-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dolphin', 66, '2024-11-05 00:00:00', '2024-11-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 55, '2024-11-16 00:00:00', '2024-11-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-11-16 00:00:00', '2024-11-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-11-18 00:00:00', '2024-11-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 66, '2024-11-09 00:00:00', '2024-11-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-11-19 00:00:00', '2024-11-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 122, '2024-11-23 00:00:00', '2024-11-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tkuma', 197, '2024-06-10 00:00:00', '2024-11-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 66, '2024-11-18 00:00:00', '2024-11-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 177, '2024-11-18 00:00:00', '2024-11-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-11-20 00:00:00', '2024-11-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 211, '2024-11-21 00:00:00', '2024-11-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 133, '2024-11-06 00:00:00', '2024-11-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-11-22 00:00:00', '2024-11-25 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 147, '2024-11-10 00:00:00', '2024-11-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 145, '2024-11-12 00:00:00', '2024-11-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-11-24 00:00:00', '2024-11-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-11-24 00:00:00', '2024-11-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-11-25 00:00:00', '2024-11-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-46', 122, '2024-11-28 00:00:00', '2024-11-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 132, '2024-11-12 00:00:00', '2024-11-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Romah', 146, '2024-11-14 00:00:00', '2024-11-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 166, '2024-11-27 00:00:00', '2024-11-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-11-28 00:00:00', '2024-12-01 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 148, '2024-11-18 00:00:00', '2024-12-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 111, '2024-11-28 00:00:00', '2024-12-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-11-28 00:00:00', '2024-12-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 66, '2024-11-29 00:00:00', '2024-12-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-45', 222, '2024-12-02 00:00:00', '2024-12-02 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Leviathan', 199, '2024-06-13 00:00:00', '2024-12-03 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-12-04 00:00:00', '2024-12-04 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 66, '2024-12-01 00:00:00', '2024-12-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-12-01 00:00:00', '2024-12-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-12-02 00:00:00', '2024-12-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-12-02 00:00:00', '2024-12-05 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-12-05 00:00:00', '2024-12-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-12-05 00:00:00', '2024-12-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-27', 122, '2024-12-08 00:00:00', '2024-12-08 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Magen', 133, '2024-11-26 00:00:00', '2024-12-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 111, '2024-12-05 00:00:00', '2024-12-09 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 377, '2024-11-25 00:00:00', '2024-12-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-12-08 00:00:00', '2024-12-11 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 55, '2024-12-08 00:00:00', '2024-12-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-12-08 00:00:00', '2024-12-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-12-09 00:00:00', '2024-12-12 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 147, '2024-11-28 00:00:00', '2024-12-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 322, '2024-12-13 00:00:00', '2024-12-13 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 211, '2024-12-11 00:00:00', '2024-12-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 111, '2024-12-12 00:00:00', '2024-12-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-12-12 00:00:00', '2024-12-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 122, '2024-12-15 00:00:00', '2024-12-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-23', 222, '2024-12-15 00:00:00', '2024-12-15 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Oz', 145, '2024-11-28 00:00:00', '2024-12-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hanit', 146, '2024-12-01 00:00:00', '2024-12-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-33', 66, '2024-12-14 00:00:00', '2024-12-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 222, '2024-12-16 00:00:00', '2024-12-16 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dracon', 166, '2024-12-08 00:00:00', '2024-12-17 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 132, '2024-11-30 00:00:00', '2024-12-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-12-15 00:00:00', '2024-12-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-44', 122, '2024-12-18 00:00:00', '2024-12-18 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 111, '2024-12-15 00:00:00', '2024-12-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-25', 211, '2024-12-15 00:00:00', '2024-12-19 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Atzmaut', 148, '2024-12-03 00:00:00', '2024-12-20 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-26', 66, '2024-12-18 00:00:00', '2024-12-21 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-40', 66, '2024-12-13 00:00:00', '2024-12-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-47', 311, '2024-12-18 00:00:00', '2024-12-22 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Rahav', 166, '2024-12-06 00:00:00', '2024-12-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Hetz', 133, '2024-12-10 00:00:00', '2024-12-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-37', 111, '2024-12-19 00:00:00', '2024-12-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-21', 211, '2024-12-19 00:00:00', '2024-12-23 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-41', 122, '2024-12-24 00:00:00', '2024-12-24 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-32', 66, '2024-12-22 00:00:00', '2024-12-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-38', 311, '2024-12-22 00:00:00', '2024-12-26 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-42', 111, '2024-12-23 00:00:00', '2024-12-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-24', 211, '2024-12-23 00:00:00', '2024-12-27 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tanin', 198, '2024-06-25 00:00:00', '2024-12-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-39', 55, '2024-12-25 00:00:00', '2024-12-28 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Lahav', 147, '2024-12-14 00:00:00', '2024-12-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nitzahon', 145, '2024-12-17 00:00:00', '2024-12-29 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Keshet', 66, '2024-12-15 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Tarshish', 132, '2024-12-19 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-34', 311, '2024-12-26 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-43', 111, '2024-12-27 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sdg-22', 211, '2024-12-27 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-12-30 00:00:00', '2024-12-30 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Eilat', 333, '2024-10-08 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Komemiyut', 100, '2024-11-17 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Nahshon', 100, '2024-12-14 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Kidon', 146, '2024-12-17 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Sufa', 148, '2024-12-21 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Herev', 133, '2024-12-24 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-35', 111, '2024-12-30 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-48', 311, '2024-12-30 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 222, '2024-12-31 00:00:00', '2024-12-31 00:00:00');
INSERT INTO Operational_Activities (Name, MissionID, StartTime, EndTime) VALUES
('Dv-36', 66, '2024-11-30 00:00:00', '2024-12-01 00:00:00');