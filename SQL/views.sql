-- views 
use st_managment;
--return all infromation  about students and instructors
create view intructor_student_detail_information as
select s.st_id, s.first_name ,s.last_name, s.email as student_email,a.status as student_status,c.course_name,c.credits,i.full_name,i.email as instructor_email,d.dept_name as departmanet_name  from Students s join Attendance a on 
s.st_id =a.student_id join  Courses c on a.course_id = c.course_id  join Instructors i on c.instructor_id = i.instructor_id  join Departments d on i.department_id = d.department_id ;


--return active students information

create view active_students as
select s.first_name, s.last_name,s.email,s.birthday,s.ID,a.status  from Students s join Attendance a on s.st_id = a.student_id 
where a.status=1;

--return max grade students numbers

create view max_grade_students as
select count(*) as student_number, g.grade from Students s join Grades g on
s.st_id = g.student_id
where g.grade=100
group by g.grade;

--return max grade students numbers in each courses


create view max_grade_students_in_courses as
SELECT 
    c.course_name,
    COUNT(*) AS student_number,
    g.grade
FROM Grades g
JOIN Students s ON g.student_id = s.st_id
JOIN Courses c ON g.course_id = c.course_id
WHERE g.grade = 100
GROUP BY c.course_name, g.grade;

