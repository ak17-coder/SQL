/* =====================================================================
   02. WHERE
   One condition per query: =  <>  >  <  >=  <=  BETWEEN  IN  LIKE  IS NULL  IS NOT NULL
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE lms1;
GO

SELECT TOP 1 * FROM Students;
SELECT TOP 1 * FROM Departments;
SELECT TOP 1 * FROM Teachers;

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] The Chennai alumni association wants a list of students from Chennai.
--     Show FirstName, LastName and City.
--     Table: Students
SELECT FirstName, LastName, City FROM Students WHERE City = 'Chennai';

-- Q2. [Simple] The accounts office wants to call every Inactive student.
--     Show FirstName, LastName, Phone and Status.
--     Table: Students
SELECT FirstName, LastName, Phone, Status FROM Students WHERE Status = 'Inactive';

-- Q3. [Simple] Which departments are located in Block C? Show DeptCode and DeptName.
--     Table: Departments
SELECT DeptCode, DeptName, Block FROM Departments where block = 'C';


-- Q4. [Simple] Show the teachers who have more than 20 years of experience.
--     Show FirstName, LastName and ExperienceYears.
--     Table: Teachers
select FirstName, LastName, ExperienceYears from Teachers where ExperienceYears > 20;


-- Q5. [Medium] The scholarship committee looks at students with a CGPA from 9.0 to 9.5 (both included).
--     Show FirstName, LastName and CGPA. Use BETWEEN.
--     Table: Students
select FirstName, LastName, CGPA from Students 
--where cgpa >= 9.0 and cgpa <= 9.5;
where cgpa between 9 and 9.5; --Includes both end

-- Q6. [Medium] The parent meeting for Maharashtra and Kerala families is on the same day.
--     Show FirstName, LastName and State of students from these two states. Use IN.
--     Table: Students
select  FirstName, LastName, State from Students 
where (State = 'Maharashtra') or (state =  'Kerala');


-- Q7. [Medium] Show the students whose email ID contains the word nair.
--     Show FirstName, LastName and Email.
--     Table: Students
select FirstName, LastName, Email from Students
where LastName = 'Nair';

-- Q8. [Complex] Students without a phone number can't get SMS alerts. Show FirstName, LastName and Phone
--     for these students. Then try WHERE Phone = NULL. Why does it return no rows?
--     Table: Students
select FirstName, LastName, Phone from Students
--where Phone = 'NULL'; we cannot compare NULL with '=' operator
where Phone is NULL; --we should use 'is NULL' if we want to compare NULL


-- Q9. [Complex] The fee team wants students who pay more than 1,00,000 per semester (FeesPaid / 2).
--     Show FirstName, FeesPaid and the semester amount in a column called FeesPerSemester.
--     Can you use the alias FeesPerSemester in the WHERE clause? Try it.
--     Table: Students
select FirstName, FeesPaid, FeesPaid / 2 as FeesPerSemester from Students where FeesPaid / 2 > 100000 ;

-- Q10. [Complex] Show the students whose first name has exactly 5 letters and starts with S
--      (for example: Sneha, Suhas). Show .
--      Table: Students
select FirstName, LastName from students
where firstname like 'S____';

select * from Students where state = 'Delhi' or state = 'Kerala';

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show all students from Hyderabad.
--      Table: Students
select firstname, lastname, city from students 
where city = 'Hyderabad';

-- HW2. [Simple] Show the FirstName, LastName and Designation of every Associate Professor.
--      Table: Teachers
select FirstName, LastName, Designation  from Teachers
where Designation = 'Associate Professor';

-- HW3. [Simple] Show the students admitted through the Management quota.
--      Show FirstName, LastName and AdmissionType.
--      Table: Students
select FirstName, LastName, AdmissionType from students
where AdmissionType = 'Management';



-- HW4. [Simple] Show the departments established after 2010. Show DeptCode, DeptName and EstablishedYear.
--      Table: Departments
--      Table: Students
select DeptCode, DeptName, EstablishedYear from Departments
where EstablishedYear > 2010;


-- HW5. [Simple] Show the FirstName, LastName and City of teachers who live in Kochi.
--      Table: Teachers
select FirstName, LastName, City from Teachers
where city = 'Kochi';

-- HW6. [Medium] Show the students born before 1 June 2005. Show FirstName, LastName and DateOfBirth.
--      Table: Students
select FirstName, LastName, DateOfBirth from students
where DateOfBirth < '2005-06-01';

-- HW7. [Medium] Show the students whose CGPA is from 6 to 7 (both included). Show FirstName, LastName and CGPA.
--      Table: Students
select FirstName, LastName, CGPA from Students
where cgpa between 6 and 7;

-- HW8. [Medium] Show the teachers whose monthly salary is from 70,000 to 1,00,000 (both included).
--      Show FirstName, Designation and Salary.
--      Table: Teachers
select  FirstName, Designation,Salary from Teachers
where salary between 70000 and 100000; 

-- HW9. [Medium] The North Karnataka coordinator wants students from Hubballi, Belagavi or Mysuru.
--      Show FirstName, LastName and City. Use IN.
--      Table: Students
select FirstName, LastName,  City from Students
where city in('Hubballi', 'Belagavi', 'Mysuru');

-- HW10. [Medium] Show the teachers who are the Principal or Visiting Faculty. Use IN.
--       Show FirstName, LastName and Designation.
--       Table: Teachers
select FirstName, LastName, Designation from Teachers
where Designation in('Principal', 'Visiting Faculty');

-- HW11. [Medium] Show the students whose last name starts with Sh (for example: Sharma, Shetty).
--       Show FirstName and LastName.
--       Table: Students
select FirstName, LastName from Students
where LastName like 'Sh%';

-- HW12. [Medium] Show the teachers whose first name ends with the letter a (for example: Meena, Divya).
--       Table: Teachers
select FirstName, LastName, DeptId from Teachers
where FirstName like '%a';

-- HW13. [Medium] Some new students haven't been given a mentor yet. Show their FirstName, LastName and MentorId.
--       Table: Students
select FirstName, LastName,  MentorId from Students
where MentorId is null;

-- HW14. [Medium] Show the teachers who don't belong to any department. Show FirstName, Designation and DeptId.
--       Table: Teachers
select FirstName, Designation, DeptId from Teachers
where DeptId is null;

-- HW15. [Medium] Show the students who are from outside Karnataka. Use <>.
--       Show FirstName, LastName and State.
--       Table: Students
select FirstName, LastName,  state from Students
where state not in('Karnataka');

-- HW16. [Complex] Show the students who pay less than 5,000 a month (FeesPaid / 12).
--       Show FirstName, FeesPaid and the monthly amount in a column called MonthlyFee.
--       Table: Students


-- HW17. [Complex] Show the students whose first name has exactly 4 letters (for example: Riya, Isha).
--       Table: Students


-- HW18. [Complex] HR wants to know which teachers would earn more than 2,00,000 a month after a 10% raise.
--       Show FirstName, Salary and the new salary in a column called NewSalary.
--       Table: Teachers


-- HW19. [Complex] Show the students who will graduate in 2027 (AdmissionYear + 4).
--       Show FirstName, AdmissionYear and GraduationYear.
--       Table: Students


-- HW20. [Complex] Show the students whose last name has a as the SECOND letter (for example: Patil, Nair).
--       Table: Students
