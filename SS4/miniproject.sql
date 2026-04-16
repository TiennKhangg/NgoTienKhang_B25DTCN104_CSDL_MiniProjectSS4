DROP DATABASE IF EXISTS miniproject_SS4;
CREATE DATABASE miniproject_SS4;
USE miniproject_SS4;
-- sinh vien
CREATE TABLE students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(100) NOT NULL UNIQUE,
    student_birth DATE NOT NULL
);
-- giao vine
CREATE TABLE teacher(
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL,
    teacher_email VARCHAR(100) NOT NULL UNIQUE
);
-- course
CREATE TABLE course(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description_course VARCHAR(255),
    lession_amount INT CHECK(lession_amount > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);
-- enrollment
CREATE TABLE enrollment(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_date DATE NOT NULL,
    student_id INT,
    course_id INT,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
    
);
-- diem
CREATE TABLE score(
    score_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK(midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK(final_score BETWEEN 0 AND 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);
INSERT INTO students (student_name, student_email, student_birth) VALUES
('Nguyen Anh Nung', 'nung@gmail.com', '2007-12-01'),
('Pham Van C', 'c@gmail.com', '2007-11-19'),
('Nguyen D', 'd@gmail.com', '2007-12-05'),
('Nguyen E', 'e@gmail.com', '2007-09-02'),
('Nguyen V', 'v@gmail.com', '2007-07-12');
INSERT INTO teacher (teacher_name, teacher_email) VALUES
('Dr. Minh', 'minh@gmail.com'),
('Dr. An', 'an@gmail.com'),
('Dr. Khoa', 'khoa@gmail.com'),
('Dr. Lan', 'lan@gmail.com'),
('Dr. Nam', 'nam@gmail.com');

INSERT INTO course (course_name, description_course, lession_amount, teacher_id) VALUES
('Database', 'Learn SQL and DB design', 20, 1),
('Java', 'Core Java programming', 25, 2),
('Web', 'HTML CSS JS', 15, 3),
('Python', 'Python for beginners', 18, 4),
('AI Intro', 'Introduction to AI', 22, 5);

INSERT INTO enrollment (student_id, course_id, enrollment_date) VALUES
(1,1,'2026-04-01'),
(1,2,'2026-04-02'),
(2,1,'2026-04-03'),
(3,3,'2026-04-04'),
(4,4,'2026-04-05');
INSERT INTO score (student_id, course_id, midterm_score, final_score) VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9),
(4,4,5,6);
-- Select
SELECT * FROM students;
SELECT * FROM teacher;
SELECT * FROM course;
SELECT * FROM enrollment;
SELECT * FROM score;
-- Update
UPDATE students
SET student_email = 'newa@gmail.com'
WHERE student_id = 1;
UPDATE course
SET description_course = 'Advanced SQL and database design'
WHERE course_id = 1;
UPDATE score
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;
-- Xoa
DELETE FROM enrollment
WHERE student_id = 4 AND course_id = 4;
DELETE FROM score
WHERE student_id = 4 AND course_id = 4;