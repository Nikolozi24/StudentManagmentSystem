					--	functions	--

-- Calculate age of a student born on 2002-05-14
SELECT dbo.calculateAge('2002-05-14') AS Age;

-- Get students with grades above 85
SELECT * FROM dbo.getAboveMinGrades(85);

-- Count students with grades above 90
SELECT dbo.getStudentCountByGrade(90) AS StudentCount;


