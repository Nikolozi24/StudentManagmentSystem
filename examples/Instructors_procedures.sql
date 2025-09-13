								-- insturctors --
-- Add instructor
EXEC addInstructor 'Dr. Arman Hakobyan', 'arman.h@example.com', 1;

-- Update instructor
EXEC updateInstructor 1, 'Dr. Arman H.', 'arman.h@example.com', 1;

-- Delete instructor
EXEC deleteInstructor 1;

-- Find instructor courses by name
EXEC findInstructorCoursesByName 'Arman';

