--functions
use st_managment
CREATE FUNCTION dbo.calculateAge (@birthday DATE)
RETURNS INT
AS
BEGIN
    DECLARE @age INT;

    SET @age = CASE 
        WHEN MONTH(@birthday) > MONTH(GETDATE()) 
             OR (MONTH(@birthday) = MONTH(GETDATE()) AND DAY(@birthday) > DAY(GETDATE()))
        THEN DATEDIFF(YEAR, @birthday, GETDATE()) - 1
        ELSE DATEDIFF(YEAR, @birthday, GETDATE())
    END;

    RETURN @age;
END;


CREATE FUNCTION dbo.getAboveMinGrades (@mingrade INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        s.first_name, 
        s.last_name, 
        s.email, 
        g.grade, 
        c.credits
    FROM Students s
    JOIN Grades g ON s.st_id = g.student_id
    JOIN Courses c ON g.course_id = c.course_id
    WHERE g.grade >= @mingrade
);

create function getStudentCountByGrade(@minGrade int)
returns int
as
begin
	declare @studentCount int;
	select @studentCount = count(*) from Students s join Grades g on s.st_id = g.student_id 
	where g.grade>=@minGrade;
	return @studentCount;
end;
