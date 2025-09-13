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
