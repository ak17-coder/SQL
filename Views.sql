create view VW_STUDENT_DETAILS
as
(select s.firstname, s.lastname, 
t.firstname as mentorname ,
d.deptname as deptname
from Students s
left join Departments d
on s.deptid = d.DeptId
left join teachers t 
on s.mentorid = t.TeacherId)

create view TEACHERS_DETAILS
as
(
select firstname + lastname as fullname, email as eid, phone as MobNo, Designation as Occupation from Teachers
)

select * from Departments


create view DEPARTMENT_TABLES
as
(
select Deptname as Branch, Block as Building from Departments
)

select * from DEPARTMENT_TABLES