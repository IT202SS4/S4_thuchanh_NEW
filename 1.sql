CREATE DATABASE onlinelearningdb_new;
USE onlinelearningdb_new;

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    des VARCHAR(255),
    sessions INT CHECK (sessions > 0)
);

CREATE TABLE teacher (
    teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm DECIMAL(3,1) CHECK (midterm >= 0 AND midterm <= 10),
    final DECIMAL(3,1) CHECK (final >= 0 AND final <= 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO student VALUES
(1,'Nguyen Minh Anh','2002-01-15','minhanh2002@student.edu'),
(2,'Tran Hoai Nam','2001-12-20','hoainam@student.edu'),
(3,'Le Thi Thu','2002-03-08','thule@student.edu'),
(4,'Pham Quang Huy','2002-07-25','quanghuy@student.edu'),
(5,'Hoang Bao Ngoc','2002-11-02','baongoc@student.edu');

INSERT INTO course VALUES
(101,'Database Systems','Introduction to relational databases and SQL',20),
(102,'Java Programming','Object-oriented programming with Java basics',25),
(103,'Web Development','Frontend development with HTML, CSS, and JavaScript',15),
(104,'AI Fundamentals','Machine learning concepts and applications',30),
(105,'Computer Networking','Principles of computer networks and protocols',18);

INSERT INTO teacher VALUES
(201,'Nguyen Van Phuc','phuc@teacher.edu'),
(202,'Tran Thi Lan','lan@teacher.edu'),
(203,'Le Hoang Nam','nam@teacher.edu'),
(204,'Pham Thi Hoa','hoa@teacher.edu'),
(205,'Hoang Van Tuan','tuan@teacher.edu');

INSERT INTO enrollment(student_id, course_id, enroll_date) VALUES
(1,101,'2024-09-01'),
(2,102,'2024-09-02'),
(3,103,'2024-09-03'),
(4,104,'2024-09-04'),
(5,105,'2024-09-05');

INSERT INTO result(student_id, course_id, midterm, final) VALUES
(1,101,8.0,9.0),
(2,102,7.5,8.5),
(3,103,6.0,7.0),
(4,104,9.0,9.5),
(5,105,5.5,6.0);

UPDATE student SET email='new_a@student.edu' WHERE student_id=1;
UPDATE course SET des='Advanced SQL concepts' WHERE course_id=101;
UPDATE result SET final=9.5 WHERE student_id=2 AND course_id=102;

DELETE FROM enrollment WHERE student_id=1 AND course_id=999;
DELETE FROM result WHERE student_id=1 AND course_id=999;

SELECT * FROM student;
SELECT * FROM teacher;
SELECT * FROM course;
SELECT * FROM enrollment;
SELECT * FROM result;
