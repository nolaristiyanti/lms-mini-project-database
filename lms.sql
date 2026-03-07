DROP DATABASE if exists lms;

-- 1. CREATE DATABASE
CREATE DATABASE lms;
USE lms;

CREATE TABLE roles (
	id INT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO roles (name) VALUES
('admin'),
('instructor'),
('student');

select * from roles order by id;

CREATE TABLE permissions (
	id INT AUTO_INCREMENT PRIMARY KEY,
	code VARCHAR(100) UNIQUE NOT NULL
);

INSERT INTO permissions (code) VALUES
('course.view'), -- 1
('course.create'),  -- 2
('course.update'), -- 3
('course.delete'), -- 4
('lesson.view'), -- 5
('lesson.create'), -- 6
('lesson.update'), -- 7
('lesson.delete'), -- 8
('certificate.issue'), -- 9
('certificate.view'), -- 10
('user.view'),-- 11
('user.create'),-- 12
('user.update'),-- 13
('user.delete');-- 14

select * from permissions order by id;

CREATE TABLE role_permissions (
	id INT AUTO_INCREMENT PRIMARY KEY,
	role_id INT NOT NULL,
	permission_id INT NOT NULL,
	FOREIGN KEY (role_id) REFERENCES roles(id),
	FOREIGN KEY (permission_id) REFERENCES permissions(id),
    UNIQUE(role_id, permission_id)
);

INSERT INTO role_permissions (role_id, permission_id) VALUES
-- ADMIN (role_id=1)
(1,1), (1,2), (1,3), (1,4), (1,5), (1,6), (1,7), (1,8), (1,9), (1,10), (1,11), (1,12), (1,13), (1,14),

-- INSTRUCTOR (role_id=2)
(2,1), (2,2), (2,3), (2,5), (2,6), (2,7), (2,8), (2,9), (2,10),

-- STUDENT (role_id=3)
(3,1), (3,5),(3,10);

select * from role_permissions order by id;

CREATE TABLE users (
	id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

INSERT INTO users (role_id, full_name, email, password) VALUES
-- 1
(1,'Admin','admin@lms.com','@admin123'),

-- 2- 16
(2,'Michael Worthington','mw@lms.com','@mw123'),
(2,'Kenny Wong','kw@lms.com','@kw123'),
(2,'Scott Klemmer','ak@lms.com','@ak123'),
(2,'Alex Cowan','aw@lms.com','@aw123'),
(2,'Richa Arora','ria@lms.com','@ria123'),

(2,'Dr. Manish Kumar','dmk@lms.com','@dmk123'),
(2,'Rav Ahuja','rah@lms.com','@rah123'),
(2,'Dee Dee Collette','ddc@lms.com','@ddc123'),
(2,'Andy Green','agr@lms.com','@agr123'),
(2,'Dr. Traci Carte','dtc@lms.com','@dtc123'),

(2,'Dr. Pooja','dp@lms.com','@dp123'),
(2,'Romeo Kienzler','rk@lms.com','@rk123'),
(2,'Abhishek Gagneja','aga@lms.com','@aga123'),
(2,'Murtaza Haider','mh@lms.com','@mh23'),
(2,'Hima Vasudevan','hv@lms.com','@hv23'),

-- 17 - 28
(3,'Nola Student','nola@lms.com','@nola123'),
(3,'Ivander Student','ivander@lms.com','@ivander123'),
(3,'Tirta Student','tirta@lms.com','@tirta123'),
(3,'Laras Student','laras@lms.com','@laras123'),
(3,'Michele Student','michele@lms.com','@michele123'),
(3,'Saifudin Student','saifudin@lms.com','@saifudin123'),

(3,'Handika Student','handika@lms.com','@handika123'),
(3,'Danu Student','danu@lms.com','@danu123'),
(3,'Reza Student','reza@lms.com','@reza123'),
(3,'Ayyub Student','ayyud@lms.com','@ayyub123'),
(3,'Andi Student','andi@lms.com','@andi123'),
(3,'Agus Student','agus@lms.com','@agus123');

select * from users order by id;

CREATE TABLE categories (
	id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);

INSERT INTO categories (category_name) VALUES
('Design and Product'),
('Computer Security and Networks'),
('Data Analysis'),
('Mobile and Web Development');

select * from categories order by id;

CREATE TABLE courses (
	id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_id INT NOT NULL,
    category_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    course_description VARCHAR(250) NOT NULL,
    price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    capacity INT,
    status VARCHAR(20) NOT NULL DEFAULT 'draft', -- draft → published → archived
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES users(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO courses (instructor_id, category_id, course_name, course_description, price, capacity, status) VALUES
(2, 1, 'UI / UX Design', 'Design High-Impact User Experiences. Research, design, and prototype effective, visually-driven websites and apps.', 0, NULL, 'published'),
(3, 1, 'Software Product Management', 'Create Better Software using Agile Practices. Master Agile development and effective interactions to drive the making of great software products.', 45000, 10, 'published'),
(4, 1, 'Interaction Design', 'Learn how to design great user experiences. Design that delights users.', 55000, 20, 'published'),
(5, 1, 'Digital Product Management', 'Implement a modern approach to product management. Master the fundamentals that create great teams and products.', 600000, 30, 'published'),
(6, 1, 'Generative AI for UI UX Design','Future-proof your UI/UX design career with GenAI. Get hands-on using GenAI in real-world UI/UX design scenarios; build a portfolio employers will love.', 0, NULL, 'draft'),

(7, 2, 'IBM Generative AI for Cybersecurity', 'Build in-demand generative AI skills and gain credentials for your cybersecurity career in 3 months or less.', 0, NULL, 'published'),
(8, 2, 'IBM IT Support', 'Build job-ready skills and prep for the CompTIA ITF+ certification exam. No prior experience needed.', 50000, 15, 'published'),
(9, 2, 'IT Fundamentals for Cybersecurity', 'Acquire the knowledge you need to work in Cybersecurity.', 150000, 25, 'published'),
(10, 2, 'Cybersecurity and the Internet of Things', 'This course is part of Cybersecurity: Developing a Program for Your Business Specialization.', 700000, 35, 'published'),
(11, 2, 'Cybersecurity: Developing a Program for Your Business','Learn to assess cyber threats and protect business information assets.', 0, NULL, 'draft'),

(12, 3, 'IBM Data Science', 'Build job-ready skills – and must-have AI skills – for an in-demand career. Earn a credential from IBM.', 0, NULL, 'published'),
(13, 3, 'Data Science Foundations', 'Unlock Academic & Career Success with Data Science.', 25000, 40, 'published')
-- (14, 3, 'IBM Data Analyst', 'Prepare for a career as a data analyst.', 175000, 50, 'published'),
-- (15, 3, 'Data Science Fundamentals with Python and SQL', 'Develop hands-on experience with Jupyter, Python, SQL. Perform Statistical Analysis on real data sets.', 750000, 60, 'published'),
-- (16, 3, 'Introduction to Data Science','Gain foundational data science skills to prepare for a career or further advanced learning in data science.', 0, NULL, 'draft')
;

select * from courses order by id;

CREATE TABLE lessons (
	id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    lesson_name VARCHAR(100) NOT NULL,
    content_type VARCHAR(20) NOT NULL, -- video/article/file/quiz/dll
    order_number INT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE(course_id, order_number)
);

INSERT INTO lessons (course_id, lesson_name, content_type, order_number) VALUES
(1, 'Visual Elements of User Interface Design', 'video', 1),
(1, 'UX Design Fundamentals', 'quiz', 2),
(1, 'Web Design: Strategy and Information Architecture', 'assignment', 3),
(2, 'Introduction to Software Product Management', 'video', 1),
(2, 'Software Processes and Agile Practices', 'quiz', 2),
(2, 'Client Needs and Software Requirements', 'assignment', 3),
(3, 'Human-Centered Design: an Introduction', 'video', 1),
(3, 'Design Principles: an Introduction', 'quiz', 2),
(3, 'Social Computing', 'assignment', 3),
(4, 'Digital Product Management: Modern Fundamentals', 'video', 1),
(4, 'Agile Meets Design Thinking', 'quiz', 2),
(4, 'Hypothesis-Driven Development', 'assignment', 3),
(5, 'Generative AI: Introduction and Applications', 'video', 1),
(5, 'Generative AI: Prompt Engineering Basics', 'quiz', 2),
(5, 'Generative AI: The Future of UX UI Design', 'assignment', 3),

(6, 'Generative AI: Introduction and Applications', 'video', 1),
(6, 'Generative AI: Prompt Engineering Basics', 'quiz', 2),
(6, 'Generative AI: Boost Your Cybersecurity Career', 'assignment', 3),
(7, 'Introduction to Technical Support', 'video', 1),
(7, 'Introduction to Hardware and Operating Systems', 'quiz', 2),
(7, 'Introduction to Software, Programming, and Databases', 'assignment', 3),
(8, 'Introduction to Cybersecurity Tools & Cyberattacks', 'video', 1),
(8, 'Operating Systems: Overview, Administration, and Security', 'quiz', 2),
(8, 'Computer Networks and Network Security', 'assignment', 3),
(9, 'Welcome to Cybersecurity and The Internet of Things!', 'video', 1),
(9, 'IoT and the Industrial Sector', 'quiz', 2),
(9, 'IoT and the Connected Home', 'assignment', 3),
(10, 'Cybersecurity and Mobility', 'video', 1),
(10, 'Cybersecurity and the Internet of Things', 'quiz', 2),
(10, 'Cybersecurity and the X-Factor', 'assignment', 3),

(11, 'What is Data Science?', 'video', 1),
(11, 'Tools for Data Science', 'quiz', 2),
(11, 'Data Science Methodology', 'assignment', 3),
(12, 'The Data Science Profession – Student View', 'video', 1),
(12, 'What is Data Science?', 'quiz', 2),
(12, 'Tools for Data Science', 'assignment', 3)
-- (13, 'Introduction to Data Analytics', 'video', 1),
-- (13, 'Excel Basics for Data Analysis', 'quiz', 2),
-- (13, 'Data Visualization and Dashboards with Excel and Cognos', 'assignment', 3),
-- (14, 'Tools for Data Science', 'video', 1),
-- (14, 'Python for Data Science, AI & Development', 'quiz', 2),
-- (14, 'Python Project for Data Science', 'assignment', 3),
-- (15, 'What is Data Science?', 'video', 1),
-- (15, 'Tools for Data Science', 'quiz', 2),
-- (15, 'Data Science Methodology', 'assignment', 3)
;

select * from lessons order by id;

CREATE TABLE enrollments (
	id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    progress INT NOT NULL DEFAULT 0, -- 0..100
    status VARCHAR(20) NOT NULL DEFAULT 'active',  -- active/completed/canceled
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE(student_id, course_id)
);

INSERT INTO enrollments (student_id, course_id, progress, status) VALUES
(17, 1, 40, 'active'), -- 1
(18, 2, 10,'active'), -- 2
(19, 3, 100, 'completed'), -- 3
(20, 4, 35, 'active'), -- 4

(21, 6, 70, 'active'), -- 5
(22, 7, 20, 'active'), -- 6
(23, 8, 100, 'completed'), -- 7
(24, 9, 15, 'active'), -- 8

(25, 11, 60, 'active'), -- 9
(26, 12, 25, 'active') -- 10
-- (27, 13, 5, 'active'),
-- (28, 14, 15, 'active')
;

select * from enrollments order by id;

CREATE TABLE payments (
	id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'pending', -- pending/paid/failed
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(id)
);

INSERT INTO payments (enrollment_id, amount, payment_status) VALUES
(1, 0,'paid'),
(2, 45000,'paid'),
(3, 55000,'paid'),
(4, 600000,'paid'),

(5, 0,'paid'),
(6, 50000,'paid'),
(7, 150000,'paid'),
(8, 700000,'paid'),

(9, 0,'paid'),
(10, 25000,'paid')
-- (11, 175000,'paid'),
-- (12, 750000,'paid')
;

select * from payments order by id;

CREATE TABLE certificates (
	id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    certificate_number VARCHAR(80) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE(student_id, course_id)
);

INSERT INTO certificates (student_id, course_id, certificate_number) VALUES
(19, 3,'CERT-DP-0001'),
(23, 8,'CERT-CSN-0001');

select * from certificates order by id;

CREATE INDEX idx_role_permissions_role ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission ON role_permissions(permission_id);

CREATE INDEX idx_users_role ON users(role_id);

CREATE INDEX idx_courses_instructor ON courses(instructor_id);
CREATE INDEX idx_courses_category ON courses(category_id);
CREATE INDEX idx_courses_status ON courses(status);

CREATE INDEX idx_lessons_course ON lessons(course_id);

CREATE INDEX idx_enrollments_course ON enrollments(course_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_status ON enrollments(status);

CREATE INDEX idx_payments_payment_status ON payments(payment_status);

CREATE INDEX idx_certificates_student ON certificates(student_id);
CREATE INDEX idx_certificates_course ON certificates(course_id);

-- SQL Fundamentals
-- 1. Tampilkan seluruh data course.
select course_name, course_description, price, capacity, status
from courses;

-- 2. Tampilkan nama course dan harga saja.
select course_name, price from courses;

-- 3. Tampilkan course dengan harga antara 50.000 sampai 200.000.
select course_name, course_description, price, capacity, status
from courses where price between 50000 and 200000;

-- 4. Tampilkan course yang memiliki kuota 0 ATAU harga di atas 500.000.
select course_name, course_description, price, capacity, status
from courses where capacity = 0 or price > 500000;

-- 5. Tampilkan 5 course dengan harga tertinggi.
select course_name, course_description, price, capacity, status 
from courses order by price desc limit 5;

-- Aggregate & Conditional Logic
-- 1. Hitung total user yang terdaftar.
select count(*) total_user from users;

-- 2. Hitung total course yang tersedia.
select count(*) total_course from courses where status = 'published';

-- 3. Hitung jumlah course per kategori.
select cat.category_name, count(c.id) jumlah_course
from courses c
join categories cat on c.category_id = cat.id
group by cat.category_name;

-- 4. Hitung rata-rata harga course per kategori.
select cat.category_name, round(avg(c.price),2) rata_harga
from courses c
join categories cat on c.category_id = cat.id
group by cat.category_name;

-- 5. Tampilkan kategori yang memiliki lebih dari 3 course.
select cat.category_name, count(c.id) jml_course
from courses c
join categories cat on c.category_id = cat.id
group by cat.category_name
having jml_course > 3;

-- Join Statements
-- 1. Tampilkan daftar course beserta nama kategorinya.
select c.course_name, cat.category_name
from courses c
join categories cat on c.category_id = cat.id;

-- 2. Tampilkan semua kategori meskipun belum memiliki course.
select cat.category_name, count(c.id) jml_course
from categories cat
left join courses c on c.category_id = cat.id
group by cat.category_name;

-- 3. Tampilkan semua user meskipun belum pernah mengupload course.
select u.full_name, c.course_name 
from users u
left join courses c on u.id = c.instructor_id
where u.role_id = 2;

-- 4. Tampilkan daftar course beserta nama instructor yang membuat course tersebut.
select c.course_name, u.full_name
from courses c
join users u on u.id = c.instructor_id;

-- 5. Tampilkan jumlah course yang dibuat oleh masing-masing instructor.
select u.full_name, count(c.id) jml_course
from courses c
join users u on u.id = c.instructor_id
group by u.full_name;