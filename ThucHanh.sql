CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    sessions INT CHECK (sessions > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    mid_score FLOAT CHECK (mid_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
        REFERENCES Enrollment(student_id, course_id)
);

-- phần 2
INSERT INTO Student VALUES
(1, 'Nguyen Van A', '2005-01-01', 'a@gmail.com'),
(2, 'Tran Thi B', '2005-02-02', 'b@gmail.com'),
(3, 'Le Van C', '2005-03-03', 'c@gmail.com'),
(4, 'Pham Thi D', '2005-04-04', 'd@gmail.com'),
(5, 'Hoang Van E', '2005-05-05', 'e@gmail.com');

INSERT INTO Teacher VALUES
(1, 'Teacher A', 't1@gmail.com'),
(2, 'Teacher B', 't2@gmail.com'),
(3, 'Teacher C', 't3@gmail.com'),
(4, 'Teacher D', 't4@gmail.com'),
(5, 'Teacher E', 't5@gmail.com');

INSERT INTO Course VALUES
(1, 'SQL Basic', 'Hoc SQL co ban', 20, 1),
(2, 'Java Core', 'Hoc Java', 25, 2),
(3, 'Web Dev', 'HTML CSS JS', 30, 3),
(4, 'Python', 'Lap trinh Python', 22, 4),
(5, 'Data Science', 'Phan tich du lieu', 35, 5);

INSERT INTO Enrollment VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,1,'2026-01-03'),
(3,3,'2026-01-04'),
(4,4,'2026-01-05'),
(5,5,'2026-01-06');

INSERT INTO Result VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9),
(4,4,5,6),
(5,5,8,8);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'SQL nang cao'
WHERE course_id = 1;

UPDATE Result
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Result;
