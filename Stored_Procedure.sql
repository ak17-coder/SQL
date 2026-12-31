create procedure sp_InsertStudents
(
@DeptId int,
@DeptCode varchar(10),
@DeptName varchar(60),
@Block char(1),
@EstablishedYear int
)
as
begin
insert into Departments
values(@DeptId, @DeptId, @DeptName, @Block, @EstablishedYear)
select * from Departments
end

EXEC	[dbo].[sp_InsertStudents]
		@DeptId = 11,
		@DeptCode = N'ALGO',
		@DeptName = N'ALGORITHMS',
		@Block = N'Z',
		@EstablishedYear = 2026

select * from Departments