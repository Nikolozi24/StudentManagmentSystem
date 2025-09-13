-----------------examples ---------
use st_managment;

--procedures

										--	student --
-- Add a student
EXEC addStudent 'Anna', 'Petrosyan', '12345678901', '2002-05-14', 'Female', 'anna.p@example.com';

-- Find student by ID
EXEC findStudentByid 1;

-- Delete student by ID
EXEC deleteStudentById 1;

-- Update student name
EXEC updateStudentName 1, 'Ani';

-- Find student by full name
EXEC findStudentyByfullName 'Anna', 'Petrosyan';

-- Find students by grade
EXEC findStudentsByGrade 90;

-- Count students by grade
EXEC countStudentsByGrade 90;
 										-- courses	--


-- Add a course
EXEC addCourseById 'Database Systems', 3, 1;

-- Find course by ID
EXEC findCourseByCourseId 1;

-- Find courses by instructor ID
EXEC findCourseByInstructorid 1;

-- Delete course by ID
EXEC deleteCourse 1;

-- Delete courses by instructor
EXEC deleteCourseByInstructor 1;

-- Update course info
EXEC updateCourseInfo 1, 'Advanced Databases', 4, 1;

-- Count instructors by course name
EXEC countInstructorsByCourse 'Database Systems';

			 						--	enrollments --
-- Add enrollment
EXEC addEnrollments 1, 1;

-- Update enrollment
EXEC updateEnrollments 1, 1, 2;

-- Delete enrollment
EXEC deleteEnrollment 1;

-- Find courses by student ID
EXEC findCoursesByStudentId 1;


								--	 Grades	--


-- Add grade
EXEC addGrade 1, 95, 1;

-- Update grade
EXEC updateGrade 1, 1, 98, 1;

-- Delete grade
EXEC deleteGrade 1;

-- Count grade rate
EXEC countGradeRate 95;

								
								-- insturctors --
-- Add instructor
EXEC addInstructor 'Dr. Arman Hakobyan', 'arman.h@example.com', 1;

-- Update instructor
EXEC updateInstructor 1, 'Dr. Arman H.', 'arman.h@example.com', 1;

-- Delete instructor
EXEC deleteInstructor 1;

-- Find instructor courses by name
EXEC findInstructorCoursesByName 'Arman';
							
								-- deparmnets	--

-- Add department
EXEC addDepartment 'Computer Science';

-- Update department
EXEC updateDepartment 1, 'Software Engineering';

-- Delete department
EXEC deleteDepartment 1;

							--	attendance	--
-- Add attendance
EXEC addAttendance 1, 1, 1;

-- Update attendance
EXEC updateAttendance 1, 1, 1, 2;

--Delete attendance
EXEC deleteAttendance @attendance_id = 1;


	-- views --
-- View all student-instructor details
SELECT * FROM intructor_student_detail_information;

-- View active students
SELECT * FROM active_students;

-- View count of students with grade 100
SELECT * FROM max_grade_students;

-- View count of top-grade students per course
SELECT * FROM max_grade_students_in_courses;
				

					--	functions	--

-- Calculate age of a student born on 2002-05-14
SELECT dbo.calculateAge('2002-05-14') AS Age;

-- Get students with grades above 85
SELECT * FROM dbo.getAboveMinGrades(85);

-- Count students with grades above 90
SELECT dbo.getStudentCountByGrade(90) AS StudentCount;



