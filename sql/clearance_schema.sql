CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(100) NOT NULL,
    graduation_year INT NOT NULL
);

CREATE TABLE clearance_units (
    unit_id INT PRIMARY KEY AUTO_INCREMENT,
    unit_name VARCHAR(100) NOT NULL -- e.g., Library, Finance, Hall of Residence, Academic Dept
);

CREATE TABLE clearance_requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(20) NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    overall_status ENUM('In Progress', 'Completed') DEFAULT 'In Progress',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE unit_approvals (
    approval_id INT PRIMARY KEY AUTO_INCREMENT,
    request_id INT NOT NULL,
    unit_id INT NOT NULL,
    status ENUM('Pending', 'Hold', 'Approved') DEFAULT 'Pending',
    remarks TEXT,
    updated_by VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (request_id) REFERENCES clearance_requests(request_id),
    FOREIGN KEY (unit_id) REFERENCES clearance_units(unit_id)
);
