USE learnhub_db;

-- Add a new student (ID will be 3)
INSERT INTO users (name, email, password, role, bio) VALUES 
('David Learner', 'david@learn.hub', 'password', 'student', 'Enthusiastic beginner in software engineering.');

-- Add a new course (ID will be 4)
INSERT INTO courses (title, description, category, instructor_id) VALUES 
('Fullstack Web Development', 'A complete guide to building web applications from frontend to backend.', 'Development', 1);

-- Register students for courses
-- Jane Student (ID 2) registers for 'Advanced React Patterns' (Course ID 1) and 'Fullstack Web Development' (Course ID 4)
-- David Learner (ID 3) registers for 'Fullstack Web Development' (Course ID 4)
INSERT INTO enrollments (user_id, course_id, progress) VALUES 
(2, 1, 25), 
(2, 4, 0),   
(3, 4, 10);  
