							--	attendance	--
-- Add attendance
EXEC addAttendance 1, 1, 1;

-- Update attendance
EXEC updateAttendance 1, 1, 1, 2;

--Delete attendance
EXEC deleteAttendance @attendance_id = 1;
