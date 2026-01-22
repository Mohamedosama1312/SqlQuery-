use Company_SD


--1.	Display (Using Union Function)
--a.	 The name and the gender of the dependence that's gender is Female and depending on Female Employee.
--b.	 And the male dependence that depends on Male Employee.

select D.Dependent_name , D.Sex  from Dependent D 
join Employee E
on E.SSN =D.ESSN
where D.Sex='F' and E.Sex='F'
union 
select D.Dependent_name , D.Sex  from Dependent D 
join Employee E
on E.SSN =D.ESSN
where D.Sex='M' and E.Sex='M'

--2.	For each project, list the project name and the total hours per week (for all employees) spent on that project.

select P.Pname ,sum(W.Hours)
from Project P 
inner join Works_for W on W.Pno=P.Pnumber   
group by P.Pname

--3.	Display the data of the department which has the smallest employee ID over all employees' ID.

select D.*  from Departments D
inner join Employee E
on  E.Dno  = D.Dnum 
where E.SSN = (select Min(SSN) from Employee)	

--4.	For each department, retrieve the department name and the maximum, minimum and average salary of its employees.

select D.Dname,  max(E.Salary) as MaxSalary ,MIN(E.Salary) as MinSalary , AVG(E.Salary) as AvgSalary    
from Departments D 
inner join Employee E 
on D.Dnum = E.Dno
group by D.Dname


--5.	List the full name of all managers who have no dependents.

select E.Fname+' '+E.Lname as FullName from  Employee E
inner join Departments D
on E.SSN = D.MGRSSN
where E.SSN not in (select DB.ESSN from Dependent DB)

--6.	For each department-- if its average salary is less than the average salary of all employees
--      display its number, name and number of its employees.

select D.Dnum ,D.Dname ,Count(E.SSN)  as Total_Emp 
from Departments D 
inner join Employee E
on E.Dno =D.Dnum
group by D.Dname ,D.Dnum
having AVG(E.Salary) < (select AVG(E.Salary)  from Employee E) 

--7.	Retrieve a list of employee’s names and the projects names they are working on ordered by department number 
--      and within each department, ordered alphabetically by last name, first name.

select E.Fname,E.Lname  ,P.Pname  from Employee E
inner join Works_for W
on W.ESSn = E.SSN
inner join Project P
on P.Pnumber = W.Pno
order by E.Dno ,E.Lname  ,E.Fname

--8.	Try to get the max 2 salaries using sub query

Select MAX(E.Salary) as max2 from Employee E
union 
select MAX(E.Salary) from Employee E  
where E.Salary < (Select MAX(E.Salary)from Employee E)
order by max2 desc
--9.	Get the full name of employees that is similar to any dependent name

select E.Fname+' '+E.Lname as FullName  from Employee E
inner join Dependent D 
on E.Fname+' '+E.Lname = D.Dependent_name

--10.	Display the employee number and name if at least one of them have dependents (use exists keyword) self-study.
--
select E.SSN, E.Fname , E.Lname   from Employee E
where EXISTS (select * from Dependent D
where D.ESSN = E.Superssn)

--11.	In the department table insert new department called "DEPT IT”,
--with id 100, employee with SSN = 112233 as a manager for this department. The start date for this manager is '1-11-2006'

insert into Departments  (Dname,Dnum,MGRSSN ,[MGRStart Date])
values ('DEPT IT',100,112233,'1-11-2006')


--12.	Do what is required if you know that : Mrs.Noha Mohamed(SSN=968574) 
--moved to be the manager of the new department (id = 100), and they give you(your SSN =102672) her position (Dept. 20 manager) 

insert into Employee (SSN , Fname , Lname, Salary , Sex , Dno)
values (102672, 'mohamed', 'osama', 100000,'M',20)

--a.	First try to update her record in the department table
update Departments 
set MGRSSN = 968574
where Dnum = 100

--b.	Update your record to be department 20 manager.
update Departments 
set MGRSSN = 102672
where Dnum = 20


--c.	Update the data of employee number=102660 to be in your teamwork (he will be supervised by you) (your SSN =102672)
--
update Employee 
set Superssn = 102672
where SSN = 321654


--13.	Unfortunately the company ended the contract with Mr. Kamel Mohamed (SSN=223344) 
--      so try to delete his data from your database in case you know that you will be temporarily in his position.
--Hint: (Check if Mr. Kamel has dependents, works as a department manager, supervises any employees or works in any 
--          projects and handle these cases).

update Employee 
set Superssn = 102672
where Superssn = 223344

update Departments 
set MGRSSN =102672
where MGRSSN =223344

delete from Dependent 
where ESSN = 223344

update Works_for
set ESSn = 102672
where ESSn = 223344


delete from Employee 
where SSN = 223344

--14.	Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30%

update Employee
set Salary =Salary* 1.3
where SSN in (
select W.ESSn
from Works_for W
join Project P
on P.Pnumber = W.Pno
where P.Pname = 'Al Rabwah'
)	