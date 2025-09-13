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
