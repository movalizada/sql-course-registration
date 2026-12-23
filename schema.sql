DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    building  VARCHAR(50)  NOT NULL
);

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_code   VARCHAR(10) PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    credits       INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id       INT NOT NULL,
    instructor_id INT NOT NULL,
    FOREIGN KEY (dept_id)       REFERENCES departments(dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);
