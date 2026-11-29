
--------------- Functions ----------------------
------------------------------------------------
Use ITI
------------ Aggregate Functions ---------------
-- Count 
select COUNT (*) [Count of instructor]
from Instructor

select COUNT (Salary) [Count of Salary]
from Instructor

select count(I.Ins_Id)  [Count of instructor] ,COUNT (Salary) [Count of Salary]
from Instructor I

--Sum
select SUM (Salary) [sum of salary]
from Instructor

select SUM (I.Ins_Name) --invalid
from Instructor I
--AVG
select Avg(Salary) [AVg of salary]
from Instructor

select Sum(Salary)/Count(Salary) [AVg of salary]
from Instructor


select Avg(Dept_Id) [AVg of salary]
from Instructor

select  AVG(I.Ins_Name) --invalid
from Instructor I
--max
select MAX(Salary) [Max salary]
from Instructor
--min
select Min(Salary) [Max salary]
from Instructor

select MAX(Ins_Name) [Max name]
from Instructor

select Min(Ins_Name) [Min name]
from Instructor
select  Dept_Id , max(Salary) over (Partition by Dept_Id)
from Instructor
select Distinct Dept_Id , MAX(salary)  over (partition by Dept_id)
from Instructor I

select  Dept_Id , MAX(salary) 
from Instructor I
group by Dept_Id

------------ Null Functions ---------------
-- ISNULL
Select ISNULL(St_Fname , 'Not Found')
From Student

Select ISNULL(St_Fname , St_Lname)
From Student

Select ISNULL(St_Age , St_Fname) -- Invalid
From Student

Select ISNULL(St_Fname , ISNULL(St_Address ,St_Lname))
From Student

Select St_Fname + ' ' + St_Lname
From Student

Select ISNULL(St_Fname , ' ') + ' ' + ISNULL(St_Lname , ' ')
From Student

-- Coalesce 
Select COALESCE(St_Fname, St_Address , St_Lname  ,'Not Found' )
From Student

------------ Date and Time Functions ---------------

Select SysDateTime() --2025-05-18 23:46:29.9158291

Select SYSUTCDATETIME() --2025-05-18 20:54:56.5835801

Select GetDate()-- 2025-05-18 23:55:22.243

Select GETUTCDATE() --2025-05-18 20:56:00.827

Select DATENAME(week, Getdate()) --num of week in year
Select DATENAME(month, Getdate()) --num of month in year

Select DATENAME(dayofyear, Getdate()) -- num of day in year
Select DATENAME(day, Getdate()) -- num of day in month
Select DATENAME(WEEKDAY, Getdate()) -- name of day in week


Select DATEPART(day ,getdate())
Select DATEPART(Week ,getdate())
Select DATEPART(month ,getdate())
Select DATEPART(Weekday ,getdate()) --num of day in week

Select DAY(Getdate()) 

Select Month(getdate()) 

Select YEAR(Getdate()) 

Select EOMONTH (getdate())

Select EOMONTH ('2/1/2025')

Select ISDATE('5-19-2025') 

Select ISDATE('19-5-2025') 

------------ Conversion Functions ---------------
use ITI
-- Convert 

select S.St_Fname + ' ' + S.St_Age
from Student S
select CONVERT(int, S.St_Fname) + ' ' + S.St_Age --invalid
from Student S

select S.St_Fname + ' ' +CONVERT(varchar(20), S.St_Age)
from Student S
Select S.St_Fname + '  ' + ISNULL(Convert(Varchar(20),S.St_Age) , ' ')
From Student S

-- Cast
Select St_Fname + ' ' + Cast(St_Age as Varchar(20))
From Student
Select ISNull (St_Fname,' notfound') + ' ' + ISNull(Cast(St_Age as Varchar(20)),' ')
From Student

Select CONVERT(varchar(max),GETDATE(),101)
Select CONVERT(varchar(max),GETDATE(),102)
Select CONVERT(varchar(max),GETDATE(),103)
Select CONVERT(varchar(max),GETDATE(),104)
Select CONVERT(varchar(max),GETDATE(),105)
Select CONVERT(varchar(max),GETDATE(),106)
Select CONVERT(varchar(max),GETDATE(),109)
--parse
Select Parse('Thursday, 7 March 2024' as Date USING 'en-US' )
SELECT PARSE('$345,98' AS money ) 
SELECT PARSE('€345,98' AS money USING 'de-DE') AS Result;
SELECT PARSE('Monday, 13 December 2010' AS datetime2 USING 'en-US') AS Result;

Select PARSE('Mariam' as date)
Select Try_Parse('Mariam' as Date)
-----------------------------string function-------------------
Select St_Fname + ' ' + St_Lname
From Student
Select St_Fname + ' ' + St_Age
From Student

Select Concat(S.St_Fname,' ' ,  S.St_Lname , ' ' , S.St_Age)
From Student S

Select Concat_ws('_',S.St_Fname,S.St_Lname , S.St_Age)
From Student S

Select Lower(St_Fname) , UPPER(St_Lname)
From Student

Select St_Fname , Len(St_Fname) 
From Student
select len('route  academy')

Select St_Fname , SUBSTRING(St_Fname , 1/*start*/ ,/*num of char*/ 2) 
From Student
--------------------------------------------------------------------------------------
------------------------------ Format ------------------------------------------------
Select FORMAT(123456789 , '###_###_###')

SELECT FORMAT(getdate(), 'd', 'en-US')		
SELECT FORMAT(getdate(), 'd', 'ar-SA')
SELECT FORMAT(getdate(), 'D', 'en-US') 
SELECT FORMAT(getdate(), 'D', 'ar-SA') 
Select FORMAT(getdate() , 'dd MM yy') 
Select FORMAT(getdate() , 'ddd MMM yyy') 
Select FORMAT(getdate(), 'dddd MMMM yyyy') 
Select FORMAT(getdate(), 'dd-MM-yyyy hh:mm:ss tt' , 'en-US') 
Select FORMAT(getdate(), 'dd-MM-yyyy hh:mm:ss tt' , 'ar-SA') 

select LTRIM('     Route academy')
select RTRIM('route academy       ')
select trim('            route academy             ')
select REVERSE('route')

----------------math-------------
select power (2,4)
select Pi()

--===================================================================
-------------------------    Group By    ----------------------------
--===================================================================


Select Dept_Id , Min(Salary) [Min Salary in Department]
From Instructor
group by Dept_Id

Select Dept_Id , Min(Salary) [Min Salary in Department]
From Instructor -- Invalid 

Select Distinct Dept_Id , Min(Salary) Over (Partition By Dept_Id) [Min Salary in Department]
From Instructor

Select Dept_Id , Salary , Min(Salary) Over (Partition By Dept_Id) [Min Salary in Department]
From Instructor


Select Count(*) [Count Of Students]
From Student


Select Dept_Id , COUNT(*) [Count Of Student Per Department]
From Student
Where Dept_Id Is not Null
Group by Dept_Id




Select Dept_Id , St_Address ,COUNT(*) [Count Of Student Per Department]
From Student
Where Dept_Id Is not Null
Group by Dept_Id , St_Address

Select Dept_Id , St_Address ,COUNT(*) [Count Of Student Per Department]
From Student
Where Dept_Id Is not Null 
Group by  St_Address , Dept_Id
--Having----

Select Dept_Id  ,COUNT(*) [Count Of Student Per Department]
From Student
Where Dept_Id Is not Null And Count(*) > 2 -- Not Valid 
Group by Dept_Id


Select Dept_Id  ,COUNT(*) [Count Of Student Per Department]
From Student
Where Dept_Id Is not Null 
Group by Dept_Id
Having Count(*) > 2


Select Avg(Salary) [Average Salary]
From Instructor
Where Count(*) > 10 -- Invalid


Select Avg(Salary) [Average Salary]
From Instructor
Having Count(*) > 10 

Select Avg(Salary) [Average Salary]
From Instructor
Having Count(*) > 15

----------------------------------------------------------------------------------------------
------------------------------------- Group By With Join -------------------------------------

Select Dept_Id , Sum(Salary) [Total Salary Per Department]
From Instructor
Where Dept_Id Is not Null
Group By Dept_Id


Select I.Dept_Id , Sum(Salary) [Total Salary Per Department]
From Instructor I , Department D
Where D.Dept_Id = I.Dept_Id
Group By I.Dept_Id


Select I.Dept_Id , D.Dept_Name , Sum(Salary) [Total Salary Per Department]
From Instructor I , Department D
Where D.Dept_Id = I.Dept_Id
Group By I.Dept_Id , D.Dept_Name

--Task   select supervisor name and count of student suprvise on  
Select Supervisor.St_Fname [Supervisor Name], Count(*)
From Student Std , Student Supervisor
Where Supervisor.St_Id = Std.St_super
Group by Supervisor.St_Fname , Supervisor.St_Id
--Write SQL queries to generate the following formats using FORMAT(GETDATE()):
--11/13/2024 --MM/dd/yyyy'
--Monday May 2025  --dddd MMMM yyyy

select format(getdate(),'MM/dd/yyy')
select format(getdate(),'dddd MMMM yyyy')

