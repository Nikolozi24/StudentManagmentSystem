---     Procedures ----

use st_managment;

--students table procedures
--add student
create procedure addStudent
@fname varchar(50),
@lname varchar(50),
@ID char(11),
@birthday date,
@gender varchar(50),
@email varchar(100)
as
begin

    begin TRY
		insert into Students (first_name,last_name, ID, birthday,gender,email)
		values(@fname,@lname,@ID,@birthday,@gender,@email)
	end TRY
 BEGIN CATCH
   PRINT 'Error: ' + ERROR_MESSAGE();
 END CATCH

end
--find student info by id

create procedure findStudentByid
@st_id int
as
begin
	begin TRY
		select * from Students 
		where st_id =@st_id
	END TRY
	BEGIN CATCH
   	 PRINT 'Error: ' + ERROR_MESSAGE();
	END CATCH
end

--delete student By id

create procedure deleteStudentById
@st_id int
as
begin
	begin TRY
		delete from Students 
		where st_id = @st_id
	end TRY
	BEGIN CATCH
	    PRINT 'Error: ' + ERROR_MESSAGE();
	END CATCH
end
--update student name By id

create procedure updateStudentName
@st_id int,
@fname varchar(50)
as
begin
	begin TRY
		update Students 
		set first_name = @fname
		where st_id = @st_id
	end TRY
	BEGIN CATCH
   		 PRINT 'Error: ' + ERROR_MESSAGE();
	END CATCH
end


--find student by first name and last name
create procedure findStudentyByfullName
@fname varchar(50),
@lname varchar(50)
as
begin
	begin try
		select * from Students 
		where first_name = @fname and last_name = @lname
	end TRY
	BEGIN CATCH
	    PRINT 'Error: ' + ERROR_MESSAGE();
	END CATCH
end

--find students By grade
 
 create procedure findStudentsByGrade
 @grade int
 as
 begin
 	begin TRY
 		 select  s.first_name, s.last_name, g.grade from Students s inner join Grades g
 		 on s.st_id = g.student_id 
 		 where g.grade = @grade	
 	end TRY
 	BEGIN CATCH
	    select 'Error: ' + ERROR_MESSAGE() as message;
	END CATCH	 
 end
 



--count students by grade
 create procedure countStudentsByGrade
 @grade int
 as
 begin
 	begin TRY
 			select count(*) as students , grade from Grades
 			where grade = @grade
 			group by grade
 	end TRY
 	BEGIN CATCH
	    select 'Error: ' + ERROR_MESSAGE() as message,
 		ERROR_LINE() as errorLine;
	END CATCH	 
 end
 

-- Courses table procedure

--adding course
create procedure addCourseById
@course_name varchar(50),
@credits int,
@instructor_id int
as
begin
	begin TRY
		
		insert into Courses(course_name,credits,instructor_id)
		values(@course_name , @credits, @instructor_id)
		
		select @course_name+'course successfully added!!!' as message;
	end TRY
	begin CATCH
		print 'error: '+ ERROR_MESSAGE();
	end CATCH
end

--search by id

create procedure findCourseByCourseId
 @course_id int
 as
 begin
 	begin TRY
		select * from Courses
		where course_id = @course_id	
		
	end TRY
	begin CATCH
		print 'error: '+ERROR_MESSAGE();
	end CATCH
	
 end
 
 --search  by instructor id
 
 create procedure findCourseByInstructorid
 @instructor_id int
 as
 begin
 	 begin TRY
 	  select course_name, instructor_id from Courses
 	  where instructor_id = @instructor_id
 	 end TRY
	begin CATCH
	  print 'error: '+ERROR_MESSAGE();
	end CATCH	
 end
 
 --delete by course id
 
 create procedure deleteCourse
 @course_id int
  as
 begin
 	 begin TRY
 	 	delete from Courses
 	 	where course_id = @course_id
 	 end TRY
	begin CATCH
	  print 'error: '+ERROR_MESSAGE() ;
	end CATCH	
 end
 
 --delete by instructor id

 create procedure deleteCourseByInstructor
 @instructor_id int
  as
 begin
 	 begin TRY
 	 	delete from Courses
 	 	where instructor_id = @instructor_id
 	 end TRY
	begin CATCH
	  print 'error: '+ERROR_MESSAGE();
	end CATCH	
 end
 
 --update
 create procedure updateCourseInfo
 @course_id int,
 @course_name varchar(50),
 @credits int,
 @instructor_id int
 
  as
 begin
 	 begin TRY
 	 	update  Courses
 	 	set 
 	 		course_name = @course_name,
 	 		credits = @credits,
 	 		instructor_id = @instructor_id
 	 	where course_id = @course_id
 	 
 	 end TRY
	begin CATCH
	  print 'error: '+ERROR_MESSAGE() ;
	end CATCH	
 end

--count Instructors by Course
 create procedure countInstructorsByCourse 
 @course_name varchar(50)
 as
 begin
 	begin TRY
 		select count(*) as Instructors_in_course, course_name from Courses
 		where course_name = @course_name
 		group by course_name
 	end TRY
	BEGIN CATCH
		select 'error: '+ ERROR_MESSAGE() as message;
	END CATCH
 end
 
 -- Enrollments table Procedures
 
 -- add Enrollments
 
 create procedure addEnrollments
 @student_id int,
 @course_id int
 as
 begin
 	 begin TRY
 	 	insert into Enrollments(student_id, course_id)
 	 	values(@student_id,@course_id)
 	 end TRY
 	 BEGIN CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	 END CATCH
 end
 
 --update Enrollments
 
 create procedure updateEnrollments
 	@enrollment_id int,
	@student_id int,
	@course_id int
	as
	begin
		BEGIN TRY
			update Enrollments
			set student_id =@student_id,
				course_id = @course_id
			where enrollment_id = @enrollment_id
		
		END TRY
		BEGIN CATCH
		
		select 'error: '+ERROR_MESSAGE() as error_message;
		END CATCH 
	end

-- delete

create procedure deleteEnrollment
 @enrollment_id int
 as
 begin
 	begin TRY
 		delete from Enrollments
 		where enrollment_id = @enrollment_id
 		
 		select 'Enrollment successfully deleted' as message;
 	end TRY
 	begin CATCH
 		select 'error:' +ERROR_MESSAGE() as message;
 	end CATCH
 end
 

 -- find out which courses are student enrolled
 create procedure findCoursesByStudentId
 @st_id int
 as
  begin
 	begin TRY
 		SELECT s.st_id, s.first_name, s.last_name,c.course_id,c.course_name,c.credits  from Students s inner join Enrollments e on
 		s.st_id = e.student_id inner join Courses c on e.course_id = c.course_id
 		where s.st_id  = @st_id;
 	end TRY
 	begin CATCH
 		select 'error:' +ERROR_MESSAGE() as message;
 	end CATCH
 end
 
 --Grade Table
 
 create procedure addGrade
 @student_id int,
 @grade int,
 @course_id int
 as
 begin
 	BEGIN TRY
 		insert into Grades(student_id,grade,course_id)
 		values(@student_id,@grade,@course_id)
 		--return success message
 		select 'Grade Seccessfully added into table!!!'as message;
	END TRY
	
	BEGIN CATCH
		select 'error: '+ERROR_MESSAGE() as message;
	END CATCH
 end	
 
 --edit 
 
 create procedure updateGrade
 @grade_id int,
 @student_id int,
 @grade int,
 @course_id int
 as
 begin
 	BEGIN TRY
 		update Grades
 	 	set student_id =@student_id,
 	 		grade = @grade,
 	 		course_id = @course_id
 	 	where grade_id =@grade_id
 		--return success message
 		select 'Grade Seccessfully edited into table!!!'as message;
	END TRY
	
	BEGIN CATCH
		select 'error: '+ERROR_MESSAGE() as message;
	END CATCH
 end	
 
 --delete Grade record
 create procedure deleteGrade
 @grade_id int
 as
 begin
 	BEGIN TRY
 		delete from Grades
 	 	where grade_id =@grade_id
 		--return success message
 		select 'Grade Seccessfully edited into table!!!'as message;
	END TRY
	
	BEGIN CATCH
		select 'error: '+ERROR_MESSAGE() as message;
	END CATCH
 end 
 
 create procedure countGradeRate
 @grade int
 as
 begin	
 	begin TRY
 	select count(*) as GradeRate, grade from Grades
 	where grade = @grade 	
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
 
 ---Instructors
 
 --add
 create procedure  addInstructor 
 @full_name varchar(100),
 @email varchar(150),
 @dep_id int
 as
  begin	
 	begin TRY
 		insert into Instructors	(full_name,email,department_id)
 		values(@full_name,@email,@dep_id)
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
 --edit
 
  create procedure  updateInstructor 
 @instructor_id int,
 @full_name varchar(100),
 @email varchar(150),
 @dep_id int
 as
  begin	
 	begin TRY
 			 update Instructors
 			 set 
 			 	full_name = @full_name,
 			 	email =@email,
 			 	department_id = @dep_id
 			 where instructor_id = @instructor_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
 --delete
 
create procedure  deleteInstructor 
@instructor_id int
 as
  begin	
 	begin TRY
 		delete from Instructors
 		where instructor_id = @instructor_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
 --find courses by instructor  full name
 
CREATE PROCEDURE findInstructorCoursesByName
    @full_name VARCHAR(100)
AS
BEGIN
    BEGIN TRY
        SELECT 
            i.full_name,
            i.email,
            c.course_name, 
            c.credits,
            d.dept_name 
        FROM Courses c
        INNER JOIN Instructors i ON i.instructor_id = c.instructor_id
        INNER JOIN Departments d ON i.department_id = d.department_id
      	WHERE i.full_name LIKE '%' + @full_name + '%'

    END TRY
    BEGIN CATCH
        SELECT 'Error: ' + ERROR_MESSAGE() AS message;
    END CATCH
END;
-- departments
 --add
 create procedure  addDepartment
 @dept_name varchar(50)
 as
  begin	
 	begin TRY
 		insert into Departments	(dept_name)
 		values(@dept_name)
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
--update 
 create procedure  updateDepartment
 @department_id int,
 @dept_name varchar(50)
 as
  begin	
 	begin TRY
 		update Departments
 		set dept_name = @dept_name
 		where department_id = @department_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
--delete

 create procedure  deleteDepartment
 @dept_id int
 as
  begin	
 	begin TRY
 		delete from Departments
 		where department_id = @dept_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 
 
 --Attendance
 

 create procedure  addAttendance
@student_id int,
@course_id int,
@status int
 as
  begin	
 	begin TRY
 		insert into Attendance(student_id,course_id,status)
 		values(@student_id,@course_id,@status)
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 --update
 
  create procedure  updateAttendance
  @attendance_id int,
@student_id int,
@course_id int
@status int
 as
  begin	
 	begin TRY
 		update Attendance
 		set student_id = @student_id,
 			course_id = @course_id,
 			status = @status
 		where attendance_id = @attendance_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 --delete
 
  create procedure  deleteAttendance
 @attendance_id int
 as
  begin	
 	begin TRY
 		delete from Attendance
 		where attendance_id =@attendance_id
 	end TRY
 	begin CATCH
 		select 'Error: '+ERROR_MESSAGE() as message;
 	end CATCH
 	
 end
 



