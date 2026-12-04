-- University Student Clearance MIS
-- Database Schema

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    index_number VARCHAR(30) UNIQUE NOT NULL,
    programme VARCHAR(150),
    level VARCHAR(20)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE clearance (
    clearance_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    department_id INT NOT NULL,
    clearance_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
