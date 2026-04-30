-- Create Database
CREATE DATABASE IF NOT EXISTS learnhub_db;
USE learnhub_db;

-- Drop tables if they exist to start fresh (optional)
DROP TABLE IF EXISTS submissions;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS course_content;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS users;

-- 1. Create Users Table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'student',
    bio TEXT,
    location VARCHAR(255),
    website VARCHAR(255),
    twitter VARCHAR(255)
);

-- 2. Create Courses Table
CREATE TABLE courses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    instructor_id BIGINT,
    FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE SET NULL
);

-- 3. Create Course Content Table (Lessons, Quizzes, Assignments)
CREATE TABLE course_content (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_id BIGINT NOT NULL,
    title VARCHAR(255) NOT NULL,
    type VARCHAR(50) NOT NULL, -- 'video', 'text', 'assignment', 'quiz'
    duration VARCHAR(50),
    url VARCHAR(500),
    body TEXT,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 4. Create Enrollments Table
CREATE TABLE enrollments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    progress INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 5. Create Submissions Table
CREATE TABLE submissions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    assignment_id BIGINT NOT NULL,
    content TEXT,
    grade VARCHAR(50),
    feedback TEXT,
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (assignment_id) REFERENCES course_content(id) ON DELETE CASCADE
);

-- ==========================================
-- Insert Mock Data
-- ==========================================

-- Insert Users
INSERT INTO users (name, email, password, role, bio) VALUES 
('Admin User', 'admin@learn.hub', 'password', 'admin', 'Senior Educator with 10 years experience.'),
('Jane Student', 'student@learn.hub', 'password', 'student', 'Eager learner specializing in frontend.');

-- Insert Courses
INSERT INTO courses (title, description, category, instructor_id) VALUES 
('Advanced React Patterns', 'Master hooks, context, and performance optimization.', 'Development', 1),
('UI/UX Fundamentals', 'Learn color theory, typography, and layout design.', 'Design', 1),
('Data Science Introduction', 'Analyze data using Python, Pandas, and Matplotlib.', 'Data Science', 1);

-- Insert Course Content
-- (For 'Advanced React Patterns' -> ID 1)
INSERT INTO course_content (course_id, title, type, duration, url) VALUES 
(1, 'Welcome & Setup', 'video', '10:00', 'https://www.youtube.com/embed/Tn6-PIqc4UM');
INSERT INTO course_content (course_id, title, type, body) VALUES 
(1, 'Understanding Hooks', 'text', 'Hooks let you use state and other React features without writing a class...');
INSERT INTO course_content (course_id, title, type, body) VALUES 
(1, 'Build a Custom Hook', 'assignment', 'Create a useFetch hook that handles loading and errors...');

-- (For 'UI/UX Fundamentals' -> ID 2)
INSERT INTO course_content (course_id, title, type, body) VALUES 
(2, 'Color Theory', 'text', 'Color theory is a practical combination of art and science...');
