-- ==============================================================
--  Student Management System — Database Setup
--  Run this ENTIRE file in MySQL Workbench once before starting
-- ==============================================================

CREATE DATABASE IF NOT EXISTS student_management_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE student_management_db;

-- ── Departments ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS departments (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    dept_name     VARCHAR(120) NOT NULL UNIQUE,
    dept_code     VARCHAR(20)  NOT NULL UNIQUE,
    hod           VARCHAR(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Courses ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS courses (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    course_name   VARCHAR(120) NOT NULL,
    course_code   VARCHAR(20)  NOT NULL UNIQUE,
    dept_id       INT NOT NULL,
    duration_years INT DEFAULT 4,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (dept_id) REFERENCES departments(id) ON DELETE CASCADE
);

-- ── Students ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS students (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    roll_number    VARCHAR(30)  NOT NULL UNIQUE,
    first_name     VARCHAR(60)  NOT NULL,
    last_name      VARCHAR(60)  NOT NULL,
    email          VARCHAR(120) NOT NULL UNIQUE,
    phone          VARCHAR(15),
    dob            DATE,
    gender         ENUM('Male','Female','Other') DEFAULT 'Male',
    address        TEXT,
    dept_id        INT,
    course_id      INT,
    semester       INT DEFAULT 1 CHECK (semester BETWEEN 1 AND 8),
    admission_year INT,
    cgpa           DECIMAL(4,2) DEFAULT 0.00,
    status         ENUM('Active','Inactive','Graduated','Dropped') DEFAULT 'Active',
    photo_url      VARCHAR(255) DEFAULT NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (dept_id)  REFERENCES departments(id) ON DELETE SET NULL,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
);

-- ── Admin Users ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS admin_users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(60)  NOT NULL UNIQUE,
    email       VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    full_name   VARCHAR(100) NOT NULL,
    role        ENUM('superadmin','admin','staff') DEFAULT 'admin',
    last_login  TIMESTAMP NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Activity Log ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS activity_log (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    admin_id    INT,
    action      VARCHAR(50)  NOT NULL,
    description TEXT,
    entity_type VARCHAR(50),
    entity_id   INT,
    logged_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES admin_users(id) ON DELETE SET NULL
);

-- ── Seed: Departments ────────────────────────────────────────
INSERT INTO departments (dept_name, dept_code, hod) VALUES
('Computer Science & Engineering', 'CSE', 'Dr. Rajesh Kumar'),
('Electronics & Communication',    'ECE', 'Dr. Sunita Sharma'),
('Mechanical Engineering',         'ME',  'Dr. Amit Verma'),
('Civil Engineering',              'CE',  'Dr. Priya Singh'),
('Information Technology',         'IT',  'Dr. Neha Gupta');

-- ── Seed: Courses ────────────────────────────────────────────
INSERT INTO courses (course_name, course_code, dept_id, duration_years) VALUES
('B.Tech Computer Science',           'BTCS', 1, 4),
('B.Tech Electronics',                'BTEC', 2, 4),
('B.Tech Mechanical',                 'BTME', 3, 4),
('B.Tech Civil',                      'BTCE', 4, 4),
('B.Tech Information Technology',     'BTIT', 5, 4),
('M.Tech Computer Science',           'MTCS', 1, 2),
('MCA',                               'MCA',  5, 3);

-- ── Seed: Admin ──────────────────────────────────────────────
INSERT INTO admin_users (username, email, password, full_name, role) VALUES
('admin',     'admin@sms.com',    'Admin@123',  'System Administrator', 'superadmin'),
('staff1',    'staff@sms.com',    'Staff@123',  'Staff Member One',     'staff');

-- ── Seed: Sample Students ────────────────────────────────────
INSERT INTO students
  (roll_number, first_name, last_name, email, phone, dob, gender, address, dept_id, course_id, semester, admission_year, cgpa, status)
VALUES
('CSE2021001','Rahul',   'Sharma',  'rahul.sharma@student.sms.com',  '9876543210', '2003-05-15', 'Male',   '12 MG Road, Delhi',       1, 1, 7, 2021, 8.75, 'Active'),
('CSE2021002','Priya',   'Singh',   'priya.singh@student.sms.com',   '9876543211', '2003-08-22', 'Female', '45 Lajpat Nagar, Delhi',  1, 1, 7, 2021, 9.10, 'Active'),
('ECE2022001','Amit',    'Kumar',   'amit.kumar@student.sms.com',    '9876543212', '2004-01-10', 'Male',   '7 Sector 18, Noida',      2, 2, 5, 2022, 7.80, 'Active'),
('ME2022001', 'Sneha',   'Verma',   'sneha.verma@student.sms.com',   '9876543213', '2004-03-28', 'Female', '23 Civil Lines, Agra',    3, 3, 5, 2022, 8.20, 'Active'),
('IT2023001', 'Vikram',  'Patel',   'vikram.patel@student.sms.com',  '9876543214', '2005-07-14', 'Male',   '56 Navrangpura, Amdavad', 5, 5, 3, 2023, 7.60, 'Active'),
('CSE2020001','Anjali',  'Gupta',   'anjali.gupta@student.sms.com',  '9876543215', '2002-11-05', 'Female', '88 Connaught Place, Delhi',1,1, 8, 2020, 9.40, 'Active'),
('CE2023001', 'Rohit',   'Joshi',   'rohit.joshi@student.sms.com',   '9876543216', '2005-02-19', 'Male',   '34 Camp Area, Pune',      4, 4, 3, 2023, 6.90, 'Active'),
('CSE2021003','Meera',   'Nair',    'meera.nair@student.sms.com',    '9876543217', '2003-09-30', 'Female', '11 Koramangala, Bengaluru',1,1, 7, 2021, 8.55, 'Inactive'),
('IT2022001', 'Arjun',   'Reddy',   'arjun.reddy@student.sms.com',   '9876543218', '2004-06-25', 'Male',   '67 Banjara Hills, Hyd',   5, 5, 5, 2022, 8.00, 'Active'),
('ME2021001', 'Pooja',   'Mishra',  'pooja.mishra@student.sms.com',  '9876543219', '2003-12-12', 'Female', '29 Hazratganj, Lucknow',  3, 3, 7, 2021, 7.45, 'Graduated');

SELECT 'Database setup complete! You can now run the application.' AS Status;
