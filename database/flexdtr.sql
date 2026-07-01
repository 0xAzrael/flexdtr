CREATE TABLE roles (

id INT AUTO_INCREMENT PRIMARY KEY,

role_name VARCHAR(100) NOT NULL UNIQUE,

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

INSERT INTO roles(role_name)

VALUES

('Super Admin'),
('Admin'),
('HR'),
('Employee');

CREATE TABLE users (

id INT AUTO_INCREMENT PRIMARY KEY,

role_id INT NOT NULL,

username VARCHAR(100) UNIQUE,

password VARCHAR(255),

status ENUM('Active','Inactive') DEFAULT 'Active',

last_login DATETIME NULL,

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY(role_id)

REFERENCES roles(id)

ON DELETE CASCADE

);

CREATE TABLE company_settings (

id INT PRIMARY KEY AUTO_INCREMENT,

company_name VARCHAR(255),

logo VARCHAR(255),

favicon VARCHAR(255),

primary_color VARCHAR(20),

sidebar_color VARCHAR(20),

theme ENUM('Light','Dark')

DEFAULT 'Light'

);


INSERT INTO company_settings(

company_name,

logo,

favicon,

primary_color,

sidebar_color,

theme

)

VALUES(

'FlexDTR',

'logo.png',

'favicon.ico',

'#0A84FF',

'#1E293B',

'Light'

);


CREATE TABLE departments(

id INT AUTO_INCREMENT PRIMARY KEY,

department_name VARCHAR(255),

description TEXT,

status ENUM(

'Active',

'Inactive'

)

DEFAULT 'Active',

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);


CREATE TABLE employees(

id INT AUTO_INCREMENT PRIMARY KEY,

user_id INT,

employee_no VARCHAR(30),

first_name VARCHAR(100),

middle_name VARCHAR(100),

last_name VARCHAR(100),

gender ENUM(

'Male',

'Female'

),

birthday DATE,

contact_no VARCHAR(30),

email VARCHAR(150),

address TEXT,

department_id INT,

position VARCHAR(150),

photo VARCHAR(255),

qr_code VARCHAR(255),

status ENUM(

'Active',

'Inactive'

)

DEFAULT 'Active',

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY(user_id)

REFERENCES users(id),

FOREIGN KEY(department_id)

REFERENCES departments(id)

);

CREATE TABLE attendance(

id INT AUTO_INCREMENT PRIMARY KEY,

employee_id INT,

attendance_date DATE,

time_in DATETIME,

lunch_out DATETIME,

lunch_in DATETIME,

time_out DATETIME,

late_minutes INT DEFAULT 0,

remarks VARCHAR(100),

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY(employee_id)

REFERENCES employees(id)

);


