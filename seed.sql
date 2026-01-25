-- Sample Data for Class Time Project

-- 1. Users (Admin, Teachers, Students)
-- All passwords are 'password123' for easy testing
INSERT INTO users (name, email, username, password, role) VALUES
('Admin User', 'admin@example.com', 'admin', 'password123', 'admin'),
('John Smith', 'john.smith@example.com', 'john_teacher', 'password123', 'teacher'),
('Sarah Johnson', 'sarah.j@example.com', 'sarah_teacher', 'password123', 'teacher'),
('Michael Brown', 'm.brown@example.com', 'michael_teacher', 'password123', 'teacher'),
('Alice Cooper', 'alice.c@example.com', 'alice_student', 'password123', 'student'),
('Bob Martin', 'bob.m@example.com', 'bob_student', 'password123', 'student'),
('Charlie Davis', 'charlie.d@example.com', 'charlie_student', 'password123', 'student'),
('Diana Prince', 'diana.p@example.com', 'diana_student', 'password123', 'student'),
('Ethan Hunt', 'ethan.h@example.com', 'ethan_student', 'password123', 'student');

-- 2. Rooms
INSERT INTO rooms (room_number, room_name, capacity, room_type) VALUES
('101', 'Math Hall', 30, 'classroom'),
('102', 'Science Lab', 25, 'lab'),
('201', 'Literature Room', 30, 'classroom'),
('202', 'History Wing', 30, 'classroom'),
('AUD', 'Main Auditorium', 200, 'auditorium');

-- 3. Courses
INSERT INTO courses (course_code, course_name, description, subject, grade_level) VALUES
('MATH101', 'Advanced Algebra', 'Introduction to complex algebraic structures', 'Mathematics', 'Grade 10'),
('SCI101', 'General Chemistry', 'Basic principles of chemistry and lab safety', 'Science', 'Grade 10'),
('ENG101', 'English Literature', 'Study of classic and modern literature', 'English', 'Grade 10'),
('HIST101', 'World History', 'Global history from ancient to modern times', 'History', 'Grade 10'),
('PHY101', 'Physics Basics', 'Introduction to classical mechanics', 'Science', 'Grade 11');

-- 4. Teachers (linked to users 2, 3, 4)
INSERT INTO teachers (user_id, employee_id, phone, subject, subjects) VALUES
(2, 'EMP001', '555-0101', 'Mathematics', ARRAY['Mathematics', 'Advanced Algebra']),
(3, 'EMP002', '555-0102', 'Science', ARRAY['Science', 'General Chemistry', 'Physics Basics']),
(4, 'EMP003', '555-0103', 'English', ARRAY['English', 'English Literature']);

-- 5. Class Sections (Rooms 101, 102, 201)
INSERT INTO class_sections (grade_level, section_name, room_id, student_capacity) VALUES
('Grade 10', 'A', 1, 30),
('Grade 10', 'B', 3, 30),
('Grade 11', 'A', 2, 25);

-- 6. Students (linked to users 5-9)
INSERT INTO students (user_id, student_id, grade_level, room_id, section) VALUES
(5, 'STU001', 'Grade 10', 1, 'A'),
(6, 'STU002', 'Grade 10', 1, 'A'),
(7, 'STU003', 'Grade 10', 2, 'B'),
(8, 'STU004', 'Grade 11', 3, 'A'),
(9, 'STU005', 'Grade 11', 3, 'A');

-- 7. Time Slots
INSERT INTO time_slots (slot_name, start_time, end_time, slot_order) VALUES
('Period 1', '08:00:00', '09:00:00', 1),
('Period 2', '09:00:00', '10:00:00', 2),
('Break', '10:00:00', '10:15:00', 3),
('Period 3', '10:15:00', '11:15:00', 4),
('Period 4', '11:15:00', '12:15:00', 5),
('Lunch', '12:15:00', '13:00:00', 6),
('Period 5', '13:00:00', '14:00:00', 7),
('Period 6', '14:00:00', '15:00:00', 8);

-- 8. Semesters
INSERT INTO semesters (semester_name, start_date, end_date) VALUES
('Fall 2024', '2024-09-01', '2024-12-20'),
('Spring 2025', '2025-01-15', '2025-05-30');

-- 9. Announcements
INSERT INTO announcements (title, content, target_audience, status) VALUES
('Welcome to the New Semester', 'We are excited to welcome all students back for the 2024-25 academic year!', 'all', 'published'),
('Teacher Meeting', 'Monthly faculty meeting will be held in the Auditorium this Friday.', 'teachers', 'published'),
('New Lab Rules', 'Please review the updated safety protocols for the Science Lab.', 'students', 'published');
