/*
===========================================================
 FLEXDTR
 Commercial QR Attendance System
 Version : 1.0
===========================================================
*/

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+08:00";

/*==========================================================
DROP OLD TABLES
==========================================================*/

SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS login_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS leave_requests;
DROP TABLE IF EXISTS holidays;
DROP TABLE IF EXISTS qr_logs;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS employee_shifts;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS positions;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS shifts;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS company_settings;

SET FOREIGN_KEY_CHECKS=1;

/*==========================================================
ROLES
==========================================================*/

CREATE TABLE roles(

    id INT AUTO_INCREMENT PRIMARY KEY,

    role_name VARCHAR(100) NOT NULL UNIQUE,

    description VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

INSERT INTO roles(role_name,description)

VALUES

('Super Admin','Full System'),

('Admin','Company Administrator'),

('HR','Human Resource'),

('Employee','Employee');

/*==========================================================
USERS
==========================================================*/

CREATE TABLE users(

    id INT AUTO_INCREMENT PRIMARY KEY,

    role_id INT NOT NULL,

    username VARCHAR(100) NOT NULL UNIQUE,

    password VARCHAR(255) NOT NULL,

    email VARCHAR(150),

    status ENUM(

        'Active',

        'Inactive'

    ) DEFAULT 'Active',

    last_login DATETIME NULL,

    remember_token VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL,

    INDEX(role_id),

    CONSTRAINT fk_users_role

        FOREIGN KEY(role_id)

        REFERENCES roles(id)

        ON DELETE CASCADE

);

/*==========================================================
COMPANY SETTINGS
==========================================================*/

CREATE TABLE company_settings(

    id INT AUTO_INCREMENT PRIMARY KEY,

    company_name VARCHAR(255) NOT NULL,

    company_address TEXT,

    company_email VARCHAR(150),

    company_phone VARCHAR(50),

    company_website VARCHAR(255),

    logo VARCHAR(255),

    favicon VARCHAR(255),

    primary_color VARCHAR(20),

    secondary_color VARCHAR(20),

    sidebar_color VARCHAR(20),

    background_color VARCHAR(20),

    font_family VARCHAR(100),

    theme ENUM(

        'Light',

        'Dark'

    ) DEFAULT 'Light',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

INSERT INTO company_settings(

company_name,

company_address,

company_email,

company_phone,

company_website,

logo,

favicon,

primary_color,

secondary_color,

sidebar_color,

background_color,

font_family,

theme

)

VALUES(

'FlexDTR',

'',

'',

'',

'',

'logo.png',

'favicon.ico',

'#0A84FF',

'#F5F5F7',

'#1E293B',

'#FFFFFF',

'Inter',

'Light'

);



/*==========================================================
PART 2
DEPARTMENTS
==========================================================*/

CREATE TABLE departments(

    id INT AUTO_INCREMENT PRIMARY KEY,

    department_code VARCHAR(20) NOT NULL UNIQUE,

    department_name VARCHAR(150) NOT NULL,

    description TEXT,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL

);

/*==========================================================
DEFAULT DEPARTMENTS
==========================================================*/

INSERT INTO departments(
    department_code,
    department_name,
    description
)
VALUES
('ADMIN','Administration','Administration Department'),
('HR','Human Resources','Human Resource Department'),
('IT','Information Technology','IT Department'),
('FIN','Finance','Finance Department'),
('OPS','Operations','Operations Department');


/*==========================================================
POSITIONS
==========================================================*/

CREATE TABLE positions(

    id INT AUTO_INCREMENT PRIMARY KEY,

    department_id INT NOT NULL,

    position_name VARCHAR(150) NOT NULL,

    description TEXT,

    basic_salary DECIMAL(12,2) DEFAULT 0,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL,

    INDEX(department_id),

    CONSTRAINT fk_position_department

        FOREIGN KEY(department_id)

        REFERENCES departments(id)

        ON DELETE CASCADE

);

/*==========================================================
DEFAULT POSITIONS
==========================================================*/

INSERT INTO positions(
department_id,
position_name,
basic_salary
)

VALUES

(1,'System Administrator',50000),

(2,'HR Manager',45000),

(3,'Software Developer',45000),

(3,'Web Developer',40000),

(3,'IT Support',28000),

(4,'Accountant',35000),

(5,'Operations Staff',25000);


/*==========================================================
SHIFTS
==========================================================*/

CREATE TABLE shifts(

    id INT AUTO_INCREMENT PRIMARY KEY,

    shift_name VARCHAR(100) NOT NULL,

    time_in TIME NOT NULL,

    lunch_out TIME,

    lunch_in TIME,

    time_out TIME NOT NULL,

    grace_minutes INT DEFAULT 15,

    working_hours DECIMAL(5,2) DEFAULT 8.00,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL

);

/*==========================================================
DEFAULT SHIFTS
==========================================================*/

INSERT INTO shifts(

shift_name,

time_in,

lunch_out,

lunch_in,

time_out,

grace_minutes,

working_hours

)

VALUES

(
'Morning Shift',
'08:00:00',
'12:00:00',
'13:00:00',
'17:00:00',
15,
8.00
),

(
'Mid Shift',
'09:00:00',
'13:00:00',
'14:00:00',
'18:00:00',
15,
8.00
),

(
'Night Shift',
'22:00:00',
'02:00:00',
'03:00:00',
'07:00:00',
15,
8.00
);


/*==========================================================
PART 2
DEPARTMENTS
==========================================================*/


/*==========================================================
DEFAULT DEPARTMENTS
==========================================================*/


/*==========================================================
POSITIONS
==========================================================*/

CREATE TABLE positions(

    id INT AUTO_INCREMENT PRIMARY KEY,

    department_id INT NOT NULL,

    position_name VARCHAR(150) NOT NULL,

    description TEXT,

    basic_salary DECIMAL(12,2) DEFAULT 0,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL,

    INDEX(department_id),

    CONSTRAINT fk_position_department

        FOREIGN KEY(department_id)

        REFERENCES departments(id)

        ON DELETE CASCADE

);

/*==========================================================
DEFAULT POSITIONS
==========================================================*/

INSERT INTO positions(
department_id,
position_name,
basic_salary
)

VALUES

(1,'System Administrator',50000),

(2,'HR Manager',45000),

(3,'Software Developer',45000),

(3,'Web Developer',40000),

(3,'IT Support',28000),

(4,'Accountant',35000),

(5,'Operations Staff',25000);


/*==========================================================
SHIFTS
==========================================================*/

CREATE TABLE shifts(

    id INT AUTO_INCREMENT PRIMARY KEY,

    shift_name VARCHAR(100) NOT NULL,

    time_in TIME NOT NULL,

    lunch_out TIME,

    lunch_in TIME,

    time_out TIME NOT NULL,

    grace_minutes INT DEFAULT 15,

    working_hours DECIMAL(5,2) DEFAULT 8.00,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL

);

/*==========================================================
DEFAULT SHIFTS
==========================================================*/

INSERT INTO shifts(

shift_name,

time_in,

lunch_out,

lunch_in,

time_out,

grace_minutes,

working_hours

)

VALUES

(
'Morning Shift',
'08:00:00',
'12:00:00',
'13:00:00',
'17:00:00',
15,
8.00
),

(
'Mid Shift',
'09:00:00',
'13:00:00',
'14:00:00',
'18:00:00',
15,
8.00
),

(
'Night Shift',
'22:00:00',
'02:00:00',
'03:00:00',
'07:00:00',
15,
8.00
);


/*==========================================================
EMPLOYEE SHIFTS
==========================================================*/

CREATE TABLE employee_shifts(

    id INT AUTO_INCREMENT PRIMARY KEY,

    employee_id INT NOT NULL,

    shift_id INT NOT NULL,

    effective_date DATE NOT NULL,

    status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX(employee_id),

    INDEX(shift_id),

    CONSTRAINT fk_employee_shift_employee

        FOREIGN KEY(employee_id)

        REFERENCES employees(id)

        ON DELETE CASCADE,

    CONSTRAINT fk_employee_shift_shift

        FOREIGN KEY(shift_id)

        REFERENCES shifts(id)

        ON DELETE CASCADE

);