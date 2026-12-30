create function fn_getStudentDetails(@studentid smallint)
returns table
as
return(
select * from Students where StudentId = @studentid)


select * from fn_getStudentDetails(1005)

