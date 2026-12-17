create table departments
(
department_id smallint constraint pk_dept_id primary key,
department_name varchar(50)
)

create table employee
(
employee smallint primary key,
employee_name varchar(50),
dpt_id smallint constraint 
fk_emp_dpt_id foreign key(dpt_id) references departments(department_id)
)

create table project
(
project_id smallint primary key,
project_name varchar(50)
)

alter table project
add emp_id smallint 

alter table project
add constraint fk_emp_id foreign key(emp_id) references employee(employee)

insert into departments values(1, 'Developent'),
(2, 'Testing'),
(3, 'R & D');

select * from departments;
select * from employee;
select * from project;

insert into project values(2, 'JanSeva', 4)

alter table departments
drop column dep_id;

alter table departments
add constraint dept_un 
unique(department_name);

alter table employee
add constraint fk_dept_name
foreign key(dept_name)
references departments(department_name);

delete from departments
where department_id = 2;

update project 
set dep_id = 1 where project_id = 1

create table teachers(
teacher_id smallint,
teacher_name varchar(50)
)

create clustered index teacher_id
on teachers(teacher_id);