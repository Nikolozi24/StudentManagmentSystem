📘 Student Management System

A comprehensive SQL Server–based database project for managing students, instructors, courses, grades, attendance, and departmental data. This system includes robust stored procedures, views, and functions to streamline operations and analytics.
🏗️ Database Schema Overview

The database includes the following core tables:

    Students: Personal and academic details of students

    Departments: Academic departments

    Instructors: Faculty members linked to departments

    Courses: Courses offered, linked to instructors

    Enrollments: Student-course relationships

    Grades: Student performance records

    Attendance: Status tracking for student participation

⚙️ Stored Procedures

CRUD operations and business logic are encapsulated in stored procedures:
👨‍🎓 Student Procedures

    addStudent, deleteStudentById, updateStudentName

    findStudentByid, findStudentyByfullName

    findStudentsByGrade, countStudentsByGrade

📚 Course Procedures

    addCourseById, deleteCourse, updateCourseInfo

    findCourseByCourseId, findCourseByInstructorid

    countInstructorsByCourse, deleteCourseByInstructor

📝 Enrollment Procedures

    addEnrollments, updateEnrollments, deleteEnrollment

    findCoursesByStudentId

🎓 Grade Procedures

    addGrade, updateGrade, deleteGrade

    countGradeRate

👨‍🏫 Instructor Procedures

    addInstructor, updateInstructor, deleteInstructor

    findInstructorCoursesByName

🏢 Department Procedures

    addDepartment, updateDepartment, deleteDepartment

📋 Attendance Procedures

    addAttendance, updateAttendance, deleteAttendance

👁️ Views

Predefined views for quick access to key insights:

    intructor_student_detail_information: Full student-instructor-course overview

    active_students: Students currently marked as active

    max_grade_students: Count of students with perfect grades

    max_grade_students_in_courses: Top-performing students per course

🧠 Scalar & Table-Valued Functions

Reusable logic for analytics and filtering:

    calculateAge(@birthday DATE): Returns age based on birthdate

    getAboveMinGrades(@mingrade INT): Returns students with grades above a threshold

    getStudentCountByGrade(@minGrade INT): Returns count of students above a grade

🚀 Getting Started

    Open SQL Server Management Studio (SSMS)

    Create a new database: st_managment

    Run the table creation script

    Execute stored procedures, views, and functions

    Use sample EXEC statements to test functionality
