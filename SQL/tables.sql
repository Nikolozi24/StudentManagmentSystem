create database st_managment;
use st_managment
-----------     Tables ------------



--student table  with basic information
create table Students(
st_id int primary key identity(1,1),
first_name varchar(50),
last_name varchar(50),
--personal number
ID char(11) not null CHECK (len(ID)=11 and ID NOT LIKE '%[^0-9]%'),
--date of born
birthday date,
gender varchar(50) check(gender in ('Male','Female')),
email varchar(100) unique
)

--department table
create table Departments(
department_id int primary key identity(1,1),
dept_name varchar(50)
)

-- Instructoirs Table
create TABLE   Instructors (
instructor_id int primary key identity(1,1),
full_name varchar(100),
email varchar(150) unique,
department_id int,
foreign key (department_id) references Departments(department_id)

)
-- Courses table

create table Courses(
course_id int primary key identity(1,1),
course_name varchar(50) not null,
credits int not null,
instructor_id int,
foreign key (instructor_id) references Instructors(instructor_id)
)
--Enrollments table

create table Enrollments(
enrollment_id int primary key identity(1,1),
student_id int,
course_id int,
foreign key (student_id) references Students(st_id),
foreign key (course_id) references Courses(course_id)
)

--Grade Table

create table Grades(
grade_id int primary key identity(1,1),
student_id int,
grade int null,
course_id int,
foreign key (student_id) references Students(st_id),
foreign key (course_id) references Courses(course_id)
)

--Attendance Table

create table Attendance(
attendance_id int primary key identity(1,1),
student_id int,
course_id int,
-- 1- active , 0 -not active , 2- not function anymore
status int check(status in(0,1,2) ),

foreign key (student_id) references Students(st_id),
foreign key (course_id) references Courses(course_id)
)
