--create table Students
--(
--ID int identity(10,1) primary key,
--Name nvarchar(25) not null,
--LastName nvarchar(50),
--MiddleName nvarchar(25),
--FinKod nchar(7),
--PhoneNumber nchar(13),
--BirthDate date
--)
--go 
--create table Groups
--(
--ID int identity(100,1) primary key,
--Name nvarchar(80) not null unique,
--CreateDate date
--)

--go
--create table GroupWithStudents
--(
--ID int identity(1,1) primary key,
--StudentID int,
--GroupID int,
--FOREIGN key(StudentID) references Students(ID)
--)
--go

--create table Faculty
--(
--ID int identity(1000,1) primary key,
--Name nvarchar(100) not null unique,
--CreateDate date,
--IsActive bit
--)
--go
--create table FacultyWithGroup
--(
--ID int identity (101,1),
--FacultyID int,
--GroupID int,
--Foreign key(FacultyID) references Faculty(ID),
--Foreign key(GroupID) references Groups(ID)
--)
----alter table GroupWithStudents add isActive bit

--SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
--FROM INFORMATION_SCHEMA.TABLES
--WHERE TABLE_TYPE = 'BASE TABLE'

--insert into Students values(N'Əli',N'Əhmədov',N'Nəsimi','XXXXXXX','+994774409754','2000-02-19')
--insert into Students values(N'Fazil',N'Şeydullayev',N'Seyfullah','XXXXXX1','+994774418754','2005-02-15')
--insert into Students values(N'Mirağa',N'Məmmədov',N'Hakan','XXXXXX2','+994774409754','2000-02-19')
--insert into Students values(N'Vüsal',N'Abdıyev',N'Fazil','XXXXXX4','+994774409754','2000-02-19')

--select * from Students

----ALTER TABLE Students
----ADD CONSTRAINT UQ_Students_Fincode UNIQUE (Finkod);

--select * from Groups

--insert into Groups values(N'317A2','2022-05-15')
--insert into Groups values(N'317A1','2022-05-15')
--insert into Groups values(N'317A3','2022-05-15')
--insert into Groups values(N'317A4','2022-05-15')

--select * from GroupWithStudents

--insert into GroupWithStudents values(10,101,1)
--insert into GroupWithStudents values(14,102,1)
--insert into GroupWithStudents values(15,103,1)
--insert into GroupWithStudents values(16,104,1)

--select * from Faculty
--insert into Faculty values(N'Informasiya və telekommunikasiya texno','2020-05-15',1)
--insert into Faculty values(N'Xüsusi texnika və texnologiya','2020-06-15',1)
--insert into Faculty values(N'Maşınqayırma','2020-05-15',1)

--select * from FacultyWithGroup
--insert into FacultyWithGroup values(1000,100)
--insert into FacultyWithGroup values(1001,101)
--insert into FacultyWithGroup values(1002,102)

--select 
--  s.Name
--  ,s.LastName
--  ,s.MiddleName
--  ,gr.Name
--  ,s.FinKod
--from Students s 
--left join GroupWithStudents g on s.ID=g.StudentID
--left join Groups gr on g.GroupID=gr.ID
--go

--create proc InsertStudents
--(
--@Name nvarchar(25),
--@LastName nvarchar(50),
--@MiddleName nvarchar(50),
--@Finkod nchar(7) ,
--@PhoneNumber nchar(13),
--@BirthDate date
--)
--as
--begin
--insert into Students(Name,LastName,MiddleName,FinKod,PhoneNumber,BirthDate) 
--values(@Name,@LastName,@MiddleName,@Finkod,@PhoneNumber,@BirthDate)
--end

--go

--Exec InsertStudents N'Firudun',N'Niftaliyev','Feyzullah','XXXX555','+994775869658','1998-05-15'

--select * from Students
use TestDB
create table Hospitals
(
ID int primary key identity,
Name nvarchar(70) unique not null,
Address nvarchar(70),
PhoneNumber char(13) unique,
Email nvarchar(35) unique
)

go

create table Doctors
(
ID int primary key identity,
FullName nvarchar(100),
Speciality nvarchar(60),
PhoneNumber nchar(13) unique,
Email nvarchar(50) unique,
HospitalID int foreign key references Hospitals(ID),
)

go

create table Patients
(
ID int primary key identity,
FullName nvarchar(70),
BirthDate date ,
Age AS DATEDIFF(YEAR, BirthDate, GETDATE()),  
CONSTRAINT CHK_Patients_Age CHECK (DATEDIFF(YEAR, BirthDate, GETDATE()) > 6)
)

go

create table Appointments
(
ID int identity primary key,
DoctorID int foreign key references Doctors(ID),
PatientID int foreign key references Patients(ID),
Date date default GetDate()
)

go

select * from Hospitals
go

create proc InsertHospitals
(
@Name nvarchar(70) ,
@Address nvarchar(70),
@PhoneNumber char(13),
@Email nvarchar(35) 
)
as
begin

insert into Hospitals(Name,Address,PhoneNumber,Email) 
values(@Name,@Address,@PhoneNumber,@Email)
end


exec InsertHospitals 
    N'Liv Bona Dea Hospital',
    N'Mehdi Abbasov 2, Bakı 1060',
    N'+994125250900',
    N'info@bonadea.org';


exec InsertHospitals 
    N'Central Clinical Hospital',
    N'Parlament prospekti 76, Bakı',
    N'+994124921092',
    N'info@merkeziklinika.az';


exec InsertHospitals 
    N'Baku Medical Plaza',
    N'M. Rəfilə × R. Bəhlulov küç. (Foreign Languages Institute yaxınlığı), Bakı',
    N'+994124044190',
    N'bmpmerkez@bmp.az';


exec InsertHospitals 
    N'Caspian International Hospital',
    N'Badamdar qəsəbəsi (Badamdar Highway yaxınlığı), Bakı',
    N'+994125025015',
    N'info@cih.az';


exec InsertHospitals 
    N'Central Customs Hospital',
    N'Kazım Kazımzadə küç., 118, Bakı',
    N'+994125370182',
    N'info@customshospital.az';


exec InsertHospitals 
    N'Medicabil Hospital',
    N'Əcəmi Naxçıvani, Binəqədi, Bakı, AZ1130',
    N'+994125623058',
    N'baki.ofis@medicabil.com';


exec InsertHospitals 
    N'Bakı Siti Hospital',
    N'Yusif Vəzir Çəmənzəminli, Nərimanov rayonu, Bakı, AZ1022',
    N'+994124410301',
    N'info@bakucityhospital.az';


exec InsertHospitals 
    N'Oksigen Klinik Hospital',
    N'Tabriz küçəsi, Narimanov metro stansiyası yaxınlığı, Bakı',
    N'+994124650023',
    N'';  


exec InsertHospitals 
    N'Neftçilər (Oil Workers) Hospital',
    N'Yusif Səfərov küç., Bakı',
    N'+994124042800',
    N'neftchi@mednet.az';

exec InsertHospitals 
    N'International SOS Baku',
    N'Yusif Səfərov küç., 1, Bakı',
    N'+994124934089',
    N'';  


    select * from Doctors
    go
    create proc İnsertDoctors
    (
       @FullName nvarchar(100),
       @Speciality nvarchar(60),
       @PhoneNumber nchar(13),
       @Email nvarchar(50) ,
       @HospitalID int 
    )
    as
    begin
    insert into Doctors(FullName,Speciality,PhoneNumber,Email,HospitalID) 
    values(@FullName,@Speciality,@PhoneNumber,@Email,@HospitalID)
    end
    
   
EXEC İnsertDoctors 
    N'Dr. Elvin Məmmədov', 
    N'Cardiologist', 
    N'+994501234001', 
    N'elvin.mammadov@hospital1.az', 
    1;


EXEC İnsertDoctors  
    N'Dr. Aysel Quliyeva', 
    N'Dermatologist', 
    N'+994501234002', 
    N'aysel.quliyeva@hospital2.az', 
    2;


EXEC İnsertDoctors  
    N'Dr. Kamran Əliyev', 
    N'Pediatrician', 
    N'+994501234003', 
    N'kamran.aliyev@hospital3.az', 
    3;

EXEC İnsertDoctors  
    N'Dr. Sevda Həsənova', 
    N'Neurologist', 
    N'+994501234004', 
    N'sevda.hasenova@hospital4.az', 
    4;

EXEC İnsertDoctors  
    N'Dr. Rəşad Rəhimov', 
    N'Surgeon', 
    N'+994501234005', 
    N'rashad.rahimov@hospital5.az', 
    5;

EXEC İnsertDoctors  
    N'Dr. Lale Məmmədova', 
    N'Gynecologist', 
    N'+994501234006', 
    N'lale.mammadova@hospital6.az', 
    6;

EXEC İnsertDoctors 
    N'Dr. Tural Həsənli', 
    N'Orthopedist', 
    N'+994501234007', 
    N'tural.hasenli@hospital7.az', 
    7;

EXEC İnsertDoctors  
    N'Dr. Nigar Əliyeva', 
    N'Ophthalmologist', 
    N'+994501234008', 
    N'nigar.aliyeva@hospital8.az', 
    8;

EXEC İnsertDoctors  
    N'Dr. Elmar Quliyev', 
    N'ENT Specialist', 
    N'+994501234009', 
    N'elmar.quliyev@hospital9.az', 
    9;

EXEC İnsertDoctors 
    N'Dr. Fidan Məmmədova', 
    N'Dentist', 
    N'+994501234010', 
    N'fidan.mammadova@hospital10.az', 
    10;

EXEC İnsertDoctors 
    N'Dr. Rüfət Əliyev', 
    N'Urologist', 
    N'+994501234011', 
    N'rufet.aliyev@hospital11.az', 
    11;

EXEC İnsertDoctors 
    N'Dr. Sevinc Həsənova', 
    N'Endocrinologist', 
    N'+994501234012', 
    N'sevinc.hasenova@hospital12.az', 
    12;

   select * from Doctors order by HospitalID

EXEC İnsertDoctors
    N'Dr. Farid Məmmədov', 
    N'Cardiologist', 
    N'+994501234013', 
    N'farid.mammadov@hospital2.az', 
    2;

EXEC İnsertDoctors 
    N'Dr. Aygün Quliyeva', 
    N'Dermatologist', 
    N'+994501234014', 
    N'aygun.quliyeva@hospital3.az', 
    3;

EXEC İnsertDoctors 
    N'Dr. Kamran Həsənov', 
    N'Surgeon', 
    N'+994501234015', 
    N'kamran.hasenov@hospital5.az', 
    5;

EXEC İnsertDoctors 
    N'Dr. Leyla Əliyeva', 
    N'Gynecologist', 
    N'+994501234016', 
    N'leyla.aliyeva@hospital6.az', 
    6;

select * from Patients
go

create proc InsertPatient
(
@FullName nvarchar(70),
@BirthDate date 

)
as
begin

insert into Patients(FullName,BirthDate) values(@FullName,@BirthDate)
end


EXEC InsertPatient  N'Elvin Məmmədov', '1990-03-15';


EXEC InsertPatient N'Aysel Quliyeva', '1985-07-22';


EXEC InsertPatient N'Kamran Əliyev', '2000-01-10';


EXEC InsertPatient N'Sevda Həsənova', '1995-11-05';


EXEC InsertPatient N'Rəşad Rəhimov', '1988-05-30';


EXEC InsertPatient N'Lale Məmmədova', '1992-08-18';


EXEC InsertPatient  N'Tural Həsənli', '2003-12-12';


EXEC InsertPatient  N'Nigar Əliyeva', '1999-06-25';


EXEC InsertPatient N'Elmar Quliyev',  '2005-02-14';


EXEC InsertPatient  N'Fazil Məmmədov', '2018-09-07';



    select * from Appointments
    go

    create proc InsertAppointment
    (
      @DoctorID int,
      @PatientID int,
      @Date date
    )
    as
    begin
    insert into Appointments (DoctorID,PatientID,Date) values(@DoctorID,@PatientID,@Date)
    end

    -- Qarışıq appointments many-to-many
EXEC InsertAppointment 1, 119, '2025-12-05';
EXEC InsertAppointment 2, 1, '2025-12-06';
EXEC InsertAppointment 3, 2, '2025-12-07';
EXEC InsertAppointment 4, 2, '2025-12-08';
EXEC InsertAppointment 5, 3, '2025-12-09';
EXEC InsertAppointment 6, 3, '2025-12-10';
EXEC InsertAppointment 7, 4, '2025-12-11';
EXEC InsertAppointment 8, 4, '2025-12-12';
EXEC InsertAppointment 9, 5, '2025-12-13';
EXEC InsertAppointment 10, 5, '2025-12-14';

EXEC InsertAppointment 11, 6, '2025-12-15';
EXEC InsertAppointment 12, 6, '2025-12-16';
EXEC InsertAppointment 13, 7, '2025-12-17';
EXEC InsertAppointment 14, 7, '2025-12-18';
EXEC InsertAppointment 15, 8, '2025-12-19';
EXEC InsertAppointment 16, 8, '2025-12-20';

EXEC InsertAppointment 1, 9, '2025-12-21';
EXEC InsertAppointment 2, 9, '2025-12-22';
EXEC InsertAppointment 3, 10, '2025-12-23';
EXEC InsertAppointment 4, 10, '2025-12-24';
EXEC InsertAppointment 5, 1, '2025-12-25';
EXEC InsertAppointment 6, 2, '2025-12-26';
EXEC InsertAppointment 7, 3, '2025-12-27';
EXEC InsertAppointment 8, 4, '2025-12-28';
EXEC InsertAppointment 9, 5, '2025-12-29';
EXEC InsertAppointment 10, 6, '2025-12-30';

EXEC InsertAppointment 11, 7, '2025-12-31';
EXEC InsertAppointment 12, 8, '2026-01-01';
EXEC InsertAppointment 13, 9, '2026-01-02';
EXEC InsertAppointment 14, 10, '2026-01-03';
EXEC InsertAppointment 15, 1, '2026-01-04';
EXEC InsertAppointment 16, 2, '2026-01-05';

select * from Patients
select * from Appointments where PatientID=1
select DC.FullName,HS.Name from Doctors DC 
    inner JOIN Hospitals HS on DC.HospitalID=HS.ID

select PT.FullName,DC.FullName,AP.Date from Patients PT 
    left join Appointments AP on PT.ID        =AP.PatientID
    LEFT join Doctors      DC ON AP.DoctorID  =DC.ID

    update Patients set BirthDate='2000-05-15' where ID=2
    select * from Patients where ID=2

    delete from Appointments where ID=1

    select * from Appointments

    delete from Doctors where ID=2

    go
    use TestDB

    go


    create function AgePatient(@Age int)
    returns table
    as
    return(
    select * from Patients where Age>@Age)
    

    select * from dbo.AgePatient(30)