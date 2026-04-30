USE learnhub_db;

-- 1. Insert remaining courses exactly as found in the frontend
INSERT INTO courses (title, description, category, instructor_id) VALUES 
('Digital Marketing 101', 'SEO, Social Media, and Email Marketing strategies.', 'Marketing', 1),
('Business Management', 'Leadership, strategy, and operations management.', 'Business', 1),
('Creative Writing', 'Storytelling techniques for fiction and non-fiction.', 'Arts', 1),
('Cybersecurity Basics', 'Protect systems and networks from digital attacks.', 'Technology', 1);

-- 2. Insert missing content for Course 1 (Advanced React Patterns)
INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'React Hooks Quiz', 'quiz', '{"questions": ["Which hook is used for side effects?"]}' 
FROM courses WHERE title = 'Advanced React Patterns';

-- 3. Insert missing content for Course 2 (UI/UX)
INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Redesign a Login Page', 'assignment', 'Take a screenshot of a bad login page and redesign it using Figma.' 
FROM courses WHERE title = 'UI/UX Fundamentals';

INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'UI/UX Design Quiz', 'quiz', '{"questions": ["What does UI stand for?"]}' 
FROM courses WHERE title = 'UI/UX Fundamentals';

-- 4. Insert missing content for Course 3 (Data Science)
INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Python Basics', 'text', 'Python is a versatile language...' 
FROM courses WHERE title = 'Data Science Introduction';

INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Data Analysis Project', 'assignment', 'Analyze the provided CSV dataset.' 
FROM courses WHERE title = 'Data Science Introduction';

INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Data Science Basics Quiz', 'quiz', '{"questions": ["Which library is primarily used for data manipulation in Python?"]}' 
FROM courses WHERE title = 'Data Science Introduction';

-- 5. Content for 'Digital Marketing 101'
INSERT INTO course_content (course_id, title, type, duration, url) 
SELECT id, 'SEO Fundamentals', 'video', '15:00', 'https://www.youtube.com/embed/dQw4w9WgXcQ' 
FROM courses WHERE title = 'Digital Marketing 101';

INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Create a Campaign', 'assignment', 'Draft a social media campaign plan.' 
FROM courses WHERE title = 'Digital Marketing 101';

-- 6. Content for 'Business Management'
INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Leadership Styles', 'text', 'Different styles of leadership...' 
FROM courses WHERE title = 'Business Management';

-- 7. Content for 'Creative Writing'
INSERT INTO course_content (course_id, title, type, body) 
SELECT id, 'Character Development', 'text', 'Creating believable characters...' 
FROM courses WHERE title = 'Creative Writing';

-- 8. Content for 'Cybersecurity Basics'
INSERT INTO course_content (course_id, title, type, duration, url) 
SELECT id, 'Network Security', 'video', '12:00', 'https://www.youtube.com/embed/dQw4w9WgXcQ' 
FROM courses WHERE title = 'Cybersecurity Basics';
