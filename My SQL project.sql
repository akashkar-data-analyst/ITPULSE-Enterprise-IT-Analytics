/* PROJECT OF 
ITPulse - Enterprise IT Operations & Analytics System
Technology: PostgreSQL, SQL, PL/pgSQL, pgADMIN*/
-- table 1
CREATE TABLE departments(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    department_code VARCHAR(50) UNIQUE,
    department_head VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL
    CHECK(status IN ('Active','Inactive'))
);
INSERT INTO departments(department_name, department_code, department_head, location, created_at, status)
VALUES('Software Development','SD01','Arjun Mehta','Bengaluru','2022-04-15 09:30:00','Active'),
('Data & Analytics','DA01','Priya Sharma','Bengaluru','2022-06-20 10:00:00','Active'),
('Human Resources','HR01','Neha Kapoor','Mumbai','2021-08-10 09:15:00','Active'),
('Finance','FN01','Rahul Varma','Mumbai','2021-09-05 09:45:00','Active'),
('Sales & Marketing','SM01','Rohan Gupta','Kolkata','2022-01-12 10:30:00','Active'),
('Customer Support','CS01','Ananya Roy','Delhi','2022-03-18 09:00:00','Active'),
('Information Technology','IT01','Vikram Singh','Hyderabad','2021-05-25 09:30:00','Active'),
('Quality Assurance','QA01','Sneha Das','Pune','2022-07-08 10:15:00','Active');
select * from departments;
-- table 2
CREATE TABLE designations(
    designation_id SERIAL PRIMARY KEY,
    designation_name VARCHAR(50) NOT NULL UNIQUE,
    designation_code VARCHAR(50) UNIQUE,
    job_level VARCHAR(50) NOT NULL,
    min_salary DECIMAL(10,2) CHECK(min_salary > 0),
    max_salary DECIMAL(10,2) CHECK(max_salary >= min_salary),
    description VARCHAR(150),
    status VARCHAR(20) NOT NULL
        CHECK(status IN ('Active','Inactive')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO designations(designation_name, designation_code, job_level,
 min_salary, max_salary, description, status, created_at)
VALUES('Software Engineer','SE01','Mid',
 40000,80000,'Develops and maintains software applications','Active','2022-04-15 09:30:00'),
('Senior Software Engineer','SSE01','Senior',
 80000,150000,'Leads complex software development tasks','Active','2022-06-20 10:00:00'),
('Data Analyst','DA01','Mid',
 35000,70000,'Analyzes business data and generates insights','Active','2022-08-10 09:15:00'),
('Data Scientist','DS01','Senior',
 70000,140000,'Builds predictive models and data solutions','Active','2022-09-05 09:45:00'),
('HR Executive','HR01','Junior',
 25000,50000,'Supports recruitment and employee management','Active','2021-08-12 10:30:00'),
('Finance Manager','FM01','Manager',
 90000,160000,'Manages financial planning and operations','Active','2021-09-18 09:00:00'),
('Sales Executive','SALE01','Junior',
 25000,55000,'Manages sales and client acquisition','Active','2022-01-12 10:30:00'),
('Support Engineer','SUE01','Mid',
 30000,65000,'Provides technical support and resolves issues','Active','2022-03-18 09:00:00'),
('QA Engineer','QA01','Mid',
 35000,75000,'Tests software and ensures product quality','Active','2022-07-08 10:15:00'),
('IT Manager','ITM01','Manager',
 100000,180000,'Oversees IT infrastructure and operations','Active','2021-05-25 09:30:00');
 select * from designations;
 -- Table 3
 CREATE TABLE employees(
    employee_id SERIAL PRIMARY KEY,
    employee_code VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INTEGER NOT NULL
        REFERENCES departments(department_id),
    designation_id INTEGER NOT NULL
        REFERENCES designations(designation_id),
    manager_id INTEGER
        REFERENCES employees(employee_id),
    employment_status VARCHAR(20) NOT NULL
        CHECK(employment_status IN
        ('Active','Inactive','On Leave','Terminated')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(manager_id IS NULL OR manager_id <> employee_id)
);
INSERT INTO employees(employee_code,first_name,last_name,email,phone,hire_date,
 department_id,designation_id,manager_id,employment_status)
VALUES('EMP001','Vikram','Singh','vikram.singh@itpulse.com','9876543210','2021-06-15',7,10,NULL,'Active'),
('EMP002','Rahul','Varma','rahul.varma@itpulse.com','9876543211','2021-08-10',4,6,1,'Active'),
('EMP003','Arjun','Mehta','arjun.mehta@itpulse.com','9876543212','2022-01-20',1,1,1,'Active'),
('EMP004','Neha','Kapoor','neha.kapoor@itpulse.com','9876543213','2022-03-05',3,5,1,'Active'),
('EMP005','Rohan','Gupta','rohan.gupta@itpulse.com','9876543214','2022-05-12',5,7,1,'Active'),
('EMP006','Ananya','Roy','ananya.roy@itpulse.com','9876543215','2022-07-18',6,8,1,'Active'),
('EMP007','Priya','Sharma','priya.sharma@itpulse.com','9876543216','2022-09-10',2,3,1,'Active'),
('EMP008','Karan','Patel','karan.patel@itpulse.com','9876543217','2022-11-15',1,1,3,'Active'),
('EMP009','Sneha','Das','sneha.das@itpulse.com','9876543218','2023-01-05',8,9,3,'Active'),
('EMP010','Amit','Kumar','amit.kumar@itpulse.com','9876543219','2023-02-20',2,4,7,'Active'),
('EMP011','Pooja','Sen','pooja.sen@itpulse.com','9876543220','2023-04-12',3,5,4,'Active'),
('EMP012','Suman','Roy','suman.roy@itpulse.com','9876543221','2023-06-18',4,6,2,'Active'),
('EMP013','Deepak','Jain','deepak.jain@itpulse.com','9876543222','2023-08-25',5,7,5,'Active'),
('EMP014','Kavita','Sharma','kavita.sharma@itpulse.com','9876543223','2023-10-08',6,8,6,'Active'),
('EMP015','Riya','Mukherjee','riya.mukherjee@itpulse.com','9876543224','2024-01-15',7,8,1,'Active'),
('EMP016','Arpita','Ghosh','arpita.ghosh@itpulse.com','9876543225','2024-03-22',8,9,9,'Active'),
('EMP017','Mohit','Agarwal','mohit.agarwal@itpulse.com','9876543226','2024-05-10',1,2,3,'Active'),
('EMP018','Saurav','Dutta','saurav.dutta@itpulse.com','9876543227','2024-07-18',2,4,7,'Active'),
('EMP019','Nisha','Singh','nisha.singh@itpulse.com','9876543228','2024-09-05',3,5,4,'Active'),
('EMP020','Raj','Das','raj.das@itpulse.com','9876543229','2025-01-12',5,7,5,'Active');
select * from employees;
-- Table 4
CREATE TABLE projects(
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    project_code VARCHAR(50) UNIQUE,
    client_name VARCHAR(100),
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(12,2) CHECK(budget > 0),
    project_status VARCHAR(20) NOT NULL
        CHECK(project_status IN
        ('Planning','In Progress','Completed','On Hold')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(end_date IS NULL OR end_date >= start_date)
);
INSERT INTO projects(project_name,project_code,client_name,start_date,end_date,budget,project_status)
VALUES('Enterprise Resource Planning System','PRJ001','TechNova Solutions',
 '2023-01-15','2023-12-20',850000,'Completed'),
('Customer Analytics Platform','PRJ002','DataCore India',
 '2024-02-01','2024-11-30',650000,'Completed'),
('E-Commerce Web Application','PRJ003','ShopSphere Pvt Ltd',
 '2024-06-10','2025-03-31',1200000,'Completed'),
('Cloud Migration Project','PRJ004','GlobalTech Services',
 '2025-01-05','2026-12-31',1500000,'In Progress'),
('Mobile Banking Application','PRJ005','SecureBank Ltd',
 '2025-04-15','2027-02-28',2000000,'In Progress'),
('AI Customer Support System','PRJ006','ConnectHub Pvt Ltd',
 '2025-08-01','2027-06-30',950000,'In Progress'),
('Cybersecurity Enhancement','PRJ007','SafeNet Corporation',
 '2026-01-10','2026-10-31',1100000,'Planning'),
('Quality Management System','PRJ008','PrimeQuality Industries',
 '2026-03-01','2026-12-31',700000,'On Hold');
 select * from projects;
 -- Table 5
 CREATE TABLE employee_projects(
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL
        REFERENCES projects(project_id),
    role_in_project VARCHAR(50) NOT NULL,
    assigned_date DATE NOT NULL,
    allocation_percentage DECIMAL(5,2)
        CHECK(allocation_percentage > 0
        AND allocation_percentage <= 100),
    assignment_status VARCHAR(20) NOT NULL
        CHECK(assignment_status IN
        ('Assigned','Completed','Removed')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id,project_id)
);
INSERT INTO employee_projects(employee_id,project_id,role_in_project,assigned_date,
 allocation_percentage,assignment_status)
VALUES(1,1,'Project Lead','2023-01-15',60,'Completed'),
(3,1,'Software Engineer','2023-01-20',40,'Completed'),
(7,2,'Data Analyst','2024-02-01',70,'Completed'),
(10,2,'Data Scientist','2024-02-05',30,'Completed'),
(8,3,'Software Engineer','2024-06-10',60,'Completed'),
(6,3,'Support Lead','2024-06-15',40,'Completed'),
(17,4,'Senior Software Engineer','2025-01-10',70,'Assigned'),
(3,4,'Software Engineer','2025-01-15',60,'Assigned'),
(15,4,'IT Support Engineer','2025-01-20',40,'Assigned'),
(10,5,'Data Scientist','2025-04-15',70,'Assigned'),
(18,5,'Data Scientist','2025-05-01',50,'Assigned'),
(1,5,'IT Infrastructure Lead','2025-05-05',20,'Assigned'),
(6,6,'Support Lead','2025-08-01',60,'Assigned'),
(14,6,'Support Engineer','2025-08-10',50,'Assigned'),
(18,6,'AI/Data Specialist','2025-09-01',40,'Assigned'),
(1,7,'Security Project Lead','2026-01-10',40,'Assigned'),
(15,7,'IT Support Engineer','2026-01-15',50,'Assigned'),
(14,7,'Security Support Engineer','2026-01-20',50,'Assigned'),
(9,8,'QA Lead','2026-03-01',60,'Assigned'),
(16,8,'QA Engineer','2026-03-05',60,'Assigned');
select * from employee_projects;
--Table 6
CREATE TABLE attendance(
    attendance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL
        CHECK(attendance_status IN
        ('Present','Absent','On Leave','Work From Home')),
    check_in TIME,
    check_out TIME,
    total_working_hours DECIMAL(5,2)
        CHECK(total_working_hours IS NULL
        OR total_working_hours >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id,attendance_date),
    CHECK(
        attendance_status IN ('Absent','On Leave')
        AND check_in IS NULL
        AND check_out IS NULL
        OR
        attendance_status IN ('Present','Work From Home')
        AND check_in IS NOT NULL
        AND check_out IS NOT NULL
    )
);
INSERT INTO attendance(employee_id,attendance_date,attendance_status,
 check_in,check_out,total_working_hours)
VALUES(1,'2026-08-20','Present','09:05:00','18:00:00',8.92),
(2,'2026-08-20','Present','09:10:00','18:05:00',8.92),
(3,'2026-08-20','Present','08:55:00','17:50:00',8.92),
(4,'2026-08-20','Present','09:15:00','18:10:00',8.92),
(5,'2026-08-20','Work From Home','09:00:00','18:00:00',9.00),
(6,'2026-08-20','Present','09:08:00','18:02:00',8.90),
(7,'2026-08-20','On Leave',NULL,NULL,NULL),
(8,'2026-08-20','Present','09:20:00','18:15:00',8.92),
(9,'2026-08-20','Absent',NULL,NULL,NULL),
(10,'2026-08-20','Present','08:50:00','17:55:00',9.08),
(11,'2026-08-20','Present','09:12:00','18:05:00',8.88),
(12,'2026-08-20','Work From Home','09:00:00','18:10:00',9.17),
(13,'2026-08-20','Present','09:05:00','18:00:00',8.92),
(14,'2026-08-20','Present','09:25:00','18:20:00',8.92),
(15,'2026-08-20','Present','09:00:00','17:45:00',8.75),
(16,'2026-08-20','On Leave',NULL,NULL,NULL),
(17,'2026-08-20','Present','09:10:00','18:00:00',8.83),
(18,'2026-08-20','Present','08:58:00','18:05:00',9.12),
(19,'2026-08-20','Absent',NULL,NULL,NULL),
(20,'2026-08-20','Work From Home','09:05:00','18:05:00',9.00);
select * from attendance;
-- Table 7
CREATE TABLE leaves(
    leave_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    leave_type VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason VARCHAR(200),
    leave_status VARCHAR(20) NOT NULL
        CHECK(leave_status IN
        ('Pending','Approved','Rejected')),
    approved_by INTEGER
        REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(end_date >= start_date),
    CHECK(
        (leave_status = 'Pending' AND approved_by IS NULL)
        OR
        (leave_status IN ('Approved','Rejected')
        AND approved_by IS NOT NULL)
    )
);

INSERT INTO leaves
(employee_id,leave_type,start_date,end_date,
 reason,leave_status,approved_by)
VALUES
(7,'Sick Leave','2026-08-20','2026-08-22',
 'Fever and doctor recommended rest','Approved',1),
(9,'Casual Leave','2026-08-20','2026-08-20',
 'Personal work at home','Approved',3),
(16,'Sick Leave','2026-08-20','2026-08-21',
 'Medical consultation and rest','Approved',9),
(11,'Paid Leave','2026-09-10','2026-09-12',
 'Family vacation','Pending',NULL),
(15,'Casual Leave','2026-09-15','2026-09-15',
 'Personal commitment','Approved',1),
(18,'Paid Leave','2026-10-05','2026-10-09',
 'Festival vacation','Pending',NULL),
(4,'Sick Leave','2026-07-18','2026-07-19',
 'Medical rest','Approved',1),
(12,'Casual Leave','2026-09-02','2026-09-02',
 'Important personal work','Rejected',2),
(19,'Sick Leave','2026-08-20','2026-08-22',
 'Seasonal illness and recovery','Approved',4),
(14,'Paid Leave','2026-12-20','2026-12-25',
 'Year end family vacation','Pending',NULL);
select * from leaves;
--Table 8
CREATE TABLE project_tasks(
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL
        REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to INTEGER NOT NULL
        REFERENCES employees(employee_id),
    task_name VARCHAR(150) NOT NULL,
    task_description TEXT,
    assigned_date DATE NOT NULL,
    due_date DATE NOT NULL,
    task_status VARCHAR(20) NOT NULL
        CHECK(task_status IN
        ('Not Started','In Progress','Completed','Blocked','Cancelled')),
    priority VARCHAR(10) NOT NULL
        CHECK(priority IN ('Low','Medium','High','Critical')),
    completed_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(due_date >= assigned_date),
    CHECK(
        (task_status = 'Completed'
        AND completed_date IS NOT NULL)
        OR
        (task_status <> 'Completed'
        AND completed_date IS NULL)
    ),
    CHECK(
        completed_date IS NULL
        OR completed_date >= assigned_date
    )
);
INSERT INTO project_tasks(project_id,assigned_to,task_name,task_description,
 assigned_date,due_date,task_status,priority,completed_date)
VALUES
(1,1,'Requirements Analysis',
 'Gather and document business requirements',
 '2023-01-16','2023-02-05','Completed','High','2023-02-03'),
(1,3,'Database Architecture',
 'Design database schema and relationships',
 '2023-02-01','2023-03-01','Completed','High','2023-02-27'),
(2,7,'Data Collection',
 'Collect and validate customer analytics data',
 '2024-02-05','2024-03-10','Completed','High','2024-03-08'),
(2,10,'Analytics Dashboard',
 'Develop customer analytics dashboard',
 '2024-03-15','2024-05-20','Completed','Medium','2024-05-18'),
(3,8,'Frontend Development',
 'Develop e-commerce user interface',
 '2024-06-15','2024-08-30','Completed','High','2024-08-28'),
(3,3,'Payment Integration',
 'Integrate secure online payment gateway',
 '2024-08-01','2024-09-15','Completed','High','2024-09-14'),
(4,15,'Cloud Infrastructure Setup',
 'Configure cloud infrastructure and environments',
 '2025-01-10','2025-02-28','Completed','High','2025-02-26'),
(4,17,'Data Migration',
 'Migrate existing application data to cloud',
 '2025-03-01','2025-05-15','Completed','High','2025-05-12'),
(5,10,'Fraud Detection Model',
 'Develop machine learning model for fraud detection',
 '2025-04-20','2025-07-30','Completed','High','2025-07-28'),
(5,18,'API Development',
 'Develop banking application REST APIs',
 '2025-05-01','2025-08-15','Completed','High','2025-08-12'),
(6,6,'Support Knowledge Base',
 'Create automated customer support knowledge base',
 '2025-08-10','2025-10-30','Completed','Medium','2025-10-28'),
(6,18,'Chatbot Integration',
 'Integrate AI chatbot with support platform',
 '2025-09-01','2026-12-15','In Progress','High',NULL),
(7,14,'Security Assessment',
 'Perform security assessment and vulnerability analysis',
 '2026-01-15','2026-03-30','Completed','High','2026-03-28'),
(7,15,'Access Control Review',
 'Review employee access permissions',
 '2026-02-01','2026-04-15','Completed','Medium','2026-04-12'),
(8,9,'Test Case Design',
 'Create functional and regression test cases',
 '2026-03-05','2026-09-20','In Progress','High',NULL),
(8,16,'Quality Testing',
 'Execute application quality and regression testing',
 '2026-04-01','2026-10-30','Not Started','Medium',NULL),
(4,3,'Cloud Performance Testing',
 'Test application performance after cloud migration',
 '2025-06-01','2025-07-15','Completed','Medium','2025-07-12'),
(5,8,'Mobile UI Testing',
 'Perform usability and mobile interface testing',
 '2025-06-15','2025-08-01','Completed','Medium','2025-07-28'),
(6,14,'Support Ticket Analysis',
 'Analyze historical customer support tickets',
 '2025-09-15','2025-11-30','Completed','Low','2025-11-28'),
(7,1,'Security Monitoring Setup',
 'Configure monitoring and security alerts',
 '2026-03-01','2026-08-30','In Progress','High',NULL);
 select * from project_tasks;
-- Table 9
CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_code VARCHAR(50) NOT NULL UNIQUE,
    asset_type VARCHAR(50) NOT NULL,
    asset_name VARCHAR(100) NOT NULL,
    brand VARCHAR(50),
    model VARCHAR(100),
    purchase_date DATE NOT NULL,
    purchase_cost DECIMAL(12,2) NOT NULL
        CHECK(purchase_cost > 0),
    warranty_expiry DATE,
    asset_status VARCHAR(20) NOT NULL
        CHECK(asset_status IN
        ('Available','Assigned','Under Repair','Retired')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(warranty_expiry IS NULL
        OR warranty_expiry >= purchase_date)
);
INSERT INTO assets(asset_code,asset_type,asset_name,brand,model,
 purchase_date,purchase_cost,warranty_expiry,asset_status)
VALUES('AST001','Laptop','Developer Laptop','Dell','Latitude 5440',
 '2023-02-10',85000,'2026-02-10','Assigned'),
('AST002','Laptop','Senior Developer Laptop','HP','EliteBook 840',
 '2024-05-18',105000,'2027-05-18','Assigned'),
('AST003','Laptop','Data Science Laptop','Lenovo','ThinkPad E14',
 '2024-01-20',95000,'2027-01-20','Assigned'),
('AST004','Laptop','Finance Manager Laptop','HP','ProBook 450 G9',
 '2023-04-15',72000,'2026-04-15','Assigned'),
('AST005','Monitor','27 Inch Monitor','LG','27MP60G',
 '2024-03-10',22000,'2027-03-10','Available'),
('AST006','Laptop','Software Engineer Laptop','Dell','Latitude 5430',
 '2025-06-15',82000,'2028-06-15','Assigned'),
('AST007','Printer','Network Printer','HP','LaserJet Pro M404',
 '2023-08-25',28000,'2026-08-25','Under Repair'),
('AST008','Monitor','24 Inch Monitor','Dell','P2422H',
 '2025-01-10',18000,'2028-01-10','Available'),
('AST009','Laptop','QA Testing Laptop','Acer','TravelMate P2',
 '2025-02-14',68000,'2028-02-14','Assigned'),
('AST010','Server','Application Server','Dell','PowerEdge R550',
 '2025-06-01',450000,'2028-06-01','Assigned'),
('AST011','Laptop','HR Laptop','Lenovo','ThinkPad L14',
 '2024-07-10',78000,'2027-07-10','Assigned'),
('AST012','Laptop','Finance Laptop','HP','ProBook 440 G9',
 '2024-08-05',74000,'2027-08-05','Assigned'),
('AST013','Laptop','Data Scientist Laptop','Dell','Latitude 7440',
 '2025-03-15',115000,'2028-03-15','Assigned'),
('AST014','Router','Enterprise Router','Cisco','ISR 4331',
 '2025-04-20',125000,'2028-04-20','Assigned'),
('AST015','Switch','Network Switch','Cisco','Catalyst 2960',
 '2025-05-10',85000,'2028-05-10','Assigned'),
('AST016','Laptop','Support Laptop','Dell','Latitude 5430',
 '2025-06-15',82000,'2028-06-15','Assigned'),
('AST017','Desktop','QA Desktop','HP','ProDesk 600 G6',
 '2024-09-12',62000,'2027-09-12','Assigned'),
('AST018','Monitor','Support Monitor','LG','24MP400',
 '2025-07-05',16000,'2028-07-05','Assigned'),
('AST019','Laptop','Data Analyst Laptop','Lenovo','ThinkPad L14',
 '2025-08-10',90000,'2028-08-10','Assigned'),
('AST020','UPS','Server UPS','APC','Easy UPS 3S',
 '2025-09-01',95000,'2028-09-01','Assigned');
 select * from assets;
-- Table 10
CREATE TABLE employee_assets (
    employee_asset_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    asset_id INTEGER NOT NULL
        REFERENCES assets(asset_id),
    assigned_date DATE NOT NULL,
    returned_date DATE,
    assignment_status VARCHAR(20) NOT NULL
        CHECK(assignment_status IN
        ('Assigned','Returned','Lost')),
    condition_on_assignment VARCHAR(20)
        CHECK(condition_on_assignment IN
        ('New','Good','Fair','Damaged')),
    condition_on_return VARCHAR(20)
        CHECK(condition_on_return IN
        ('Good','Fair','Damaged')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(returned_date IS NULL
        OR returned_date >= assigned_date),
    CHECK(
        (assignment_status = 'Assigned'
        AND returned_date IS NULL)
        OR
        (assignment_status = 'Returned'
        AND returned_date IS NOT NULL)
        OR
        (assignment_status = 'Lost'
        AND returned_date IS NULL)
    ),
    CHECK(
        (assignment_status = 'Returned'
        AND condition_on_return IS NOT NULL)
        OR
        assignment_status <> 'Returned'
    )
);
INSERT INTO employee_assets
(employee_id,asset_id,assigned_date,returned_date,
 assignment_status,condition_on_assignment,condition_on_return)
VALUES
(3,1,'2023-02-15',NULL,'Assigned','New',NULL),
(17,2,'2024-05-22',NULL,'Assigned','New',NULL),
(10,3,'2024-01-25',NULL,'Assigned','New',NULL),
(2,4,'2023-04-20',NULL,'Assigned','New',NULL),
(6,5,'2024-03-15','2025-12-20','Returned','New','Good'),
(8,6,'2025-06-20',NULL,'Assigned','New',NULL),
(13,7,'2023-09-01','2026-01-10','Returned','Good','Damaged'),
(9,9,'2025-02-20',NULL,'Assigned','New',NULL),
(1,10,'2025-06-05',NULL,'Assigned','New',NULL),
(4,11,'2024-07-15',NULL,'Assigned','New',NULL),
(12,12,'2024-08-10',NULL,'Assigned','New',NULL),
(18,13,'2025-03-25',NULL,'Assigned','New',NULL),
(1,14,'2025-04-25',NULL,'Assigned','New',NULL),
(15,15,'2025-05-15',NULL,'Assigned','New',NULL),
(14,16,'2025-06-20',NULL,'Assigned','New',NULL),
(16,17,'2024-09-18',NULL,'Assigned','Good',NULL),
(5,18,'2025-07-10',NULL,'Assigned','New',NULL),
(7,19,'2025-08-15',NULL,'Assigned','New',NULL),
(11,20,'2025-09-05',NULL,'Assigned','New',NULL);
CREATE UNIQUE INDEX uq_active_asset_assignment
ON employee_assets(asset_id)
WHERE assignment_status = 'Assigned';
select * from employee_assets;
-- Table 11
CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    ticket_number VARCHAR(30) NOT NULL UNIQUE,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    assigned_to INTEGER
        REFERENCES employees(employee_id),
    ticket_subject VARCHAR(150) NOT NULL,
    ticket_description TEXT,
    category VARCHAR(50) NOT NULL,
    priority VARCHAR(20) NOT NULL
        CHECK(priority IN
        ('Low','Medium','High','Critical')),
    ticket_status VARCHAR(20) NOT NULL
        CHECK(ticket_status IN
        ('Open','In Progress','Resolved','Closed')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP,
    CHECK(resolved_at IS NULL
        OR resolved_at >= created_at),
    CHECK(
        (ticket_status IN ('Open','In Progress')
        AND resolved_at IS NULL)
        OR
        (ticket_status IN ('Resolved','Closed')
        AND resolved_at IS NOT NULL)
    )
);

INSERT INTO support_tickets(ticket_number,employee_id,assigned_to,ticket_subject,
 ticket_description,category,priority,ticket_status,
 created_at,resolved_at)
VALUES('TKT001',3,15,'Laptop Performance Issue',
 'Laptop is running slowly during development tasks',
 'Hardware','High','Resolved',
 '2026-01-12 09:30:00','2026-01-13 16:00:00'),
('TKT002',5,14,'VPN Connection Problem',
 'Unable to connect to company VPN from home',
 'Network','High','Closed',
 '2026-02-05 10:15:00','2026-02-05 15:30:00'),
('TKT003',8,1,'Database Access Request',
 'Requesting access to project database environment',
 'Access','Medium','Resolved',
 '2026-02-18 11:00:00','2026-02-19 14:20:00'),
('TKT004',10,15,'Email Synchronization Issue',
 'Corporate email is not synchronizing on laptop',
 'Software','Medium','Closed',
 '2026-03-02 09:45:00','2026-03-02 13:10:00'),
('TKT005',12,15,'System Login Failure',
 'Unable to login to internal application',
 'Access','High','Resolved',
 '2026-03-15 14:20:00','2026-03-16 10:00:00'),
('TKT006',14,1,'Network Slowness',
 'Office network is slow during working hours',
 'Network','Critical','In Progress',
 '2026-04-08 10:30:00',NULL),
('TKT007',15,14,'Monitor Display Issue',
 'External monitor showing intermittent flickering',
 'Hardware','Low','Closed',
 '2026-04-20 12:00:00','2026-04-21 11:30:00'),
('TKT008',16,15,'Application Error',
 'Quality testing environment showing application errors',
 'Software','High','In Progress',
 '2026-05-05 09:20:00',NULL),
('TKT009',19,15,'Password Reset',
 'User account password reset request',
 'Access','Low','Closed',
 '2026-05-18 15:00:00','2026-05-18 15:25:00'),
('TKT010',20,1,'Server Monitoring Alert',
 'Application server generated repeated warning alerts',
 'Infrastructure','Critical','Open',
 '2026-06-10 08:45:00',NULL),
('TKT011',7,15,'Database Connection Timeout',
 'Analytics database connection is timing out',
 'Database','High','Resolved',
 '2026-06-18 09:10:00','2026-06-18 17:00:00'),
('TKT012',9,14,'Software Installation Request',
 'Request to install approved development software',
 'Software','Medium','Closed',
 '2026-07-02 10:00:00','2026-07-02 14:00:00');
 select * from support_tickets;
 --table 12
 CREATE TABLE ticket_updates (
    update_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL
        REFERENCES support_tickets(ticket_id)
        ON DELETE CASCADE,
    updated_by INTEGER NOT NULL
        REFERENCES employees(employee_id),
    update_type VARCHAR(30) NOT NULL
        CHECK(update_type IN
        ('Comment','Status Change','Assignment','Resolution')),
    update_message TEXT NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(old_status IS NULL OR old_status IN
        ('Open','In Progress','Resolved','Closed')),
    CHECK(new_status IS NULL OR new_status IN
        ('Open','In Progress','Resolved','Closed'))
);

INSERT INTO ticket_updates
(ticket_id,updated_by,update_type,update_message,
 old_status,new_status,updated_at)
VALUES(1,15,'Assignment',
 'Ticket assigned to IT support engineer',
 'Open','In Progress','2026-01-12 10:00:00'),
(1,15,'Resolution',
 'Laptop performance issue resolved',
 'In Progress','Resolved','2026-01-13 16:00:00'),
(2,14,'Comment',
 'VPN configuration checked and corrected',
 'Open','In Progress','2026-02-05 12:30:00'),
(2,14,'Resolution',
 'VPN connection restored successfully',
 'In Progress','Closed','2026-02-05 15:30:00'),
(3,1,'Assignment',
 'Database access request assigned',
 'Open','In Progress','2026-02-18 12:00:00'),
(3,1,'Resolution',
 'Database access permissions granted',
 'In Progress','Resolved','2026-02-19 14:20:00'),
(4,15,'Resolution',
 'Email synchronization settings corrected',
 'Open','Closed','2026-03-02 13:10:00'),
(6,1,'Comment',
 'Network switch and bandwidth utilization are being investigated',
 'Open','In Progress','2026-04-08 11:15:00'),
(8,15,'Comment',
 'Application logs collected for investigation',
 'Open','In Progress','2026-05-05 10:00:00'),
(10,1,'Comment',
 'Server monitoring alerts are under investigation',
 'Open','Open','2026-06-10 09:30:00'),
(11,15,'Resolution',
 'Database connection issue fixed',
 'Open','Resolved','2026-06-18 17:00:00'),
(12,14,'Resolution',
 'Requested software installed successfully',
 'Open','Closed','2026-07-02 14:00:00');
 select * from ticket_updates;
 -- Table 13
 CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    reviewer_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_rating DECIMAL(3,1) NOT NULL
        CHECK(overall_rating >= 1
        AND overall_rating <= 5),
    performance_level VARCHAR(30) NOT NULL
        CHECK(performance_level IN
        ('Outstanding','Exceeds Expectations',
         'Meets Expectations','Needs Improvement')),
    strengths TEXT,
    improvement_areas TEXT,
    review_comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(review_period_end >= review_period_start),
    CHECK(employee_id <> reviewer_id)
);

INSERT INTO performance_reviews
(employee_id,reviewer_id,review_period_start,review_period_end,
 overall_rating,performance_level,strengths,
 improvement_areas,review_comments)
VALUES
(2,1,'2025-01-01','2025-12-31',4.5,'Outstanding',
 'Strong financial planning and analytical ability',
 'Improve automation of financial reporting',
 'Consistently delivered high quality financial work'),

(3,1,'2025-01-01','2025-12-31',4.2,'Exceeds Expectations',
 'Strong programming and problem solving',
 'Improve technical documentation',
 'Performed well in software development projects'),

(5,1,'2025-01-01','2025-12-31',4.0,'Meets Expectations',
 'Good communication and client coordination',
 'Improve data driven reporting',
 'Successfully completed assigned sales responsibilities'),

(7,1,'2025-01-01','2025-12-31',4.4,'Exceeds Expectations',
 'Strong analytical and reporting skills',
 'Improve advanced automation',
 'Delivered reliable analytics reports'),

(8,3,'2025-01-01','2025-12-31',4.6,'Outstanding',
 'Excellent development and debugging skills',
 'Improve technical documentation',
 'Made significant contribution to application development'),

(10,7,'2025-01-01','2025-12-31',4.3,'Exceeds Expectations',
 'Strong machine learning and analytical skills',
 'Improve model deployment skills',
 'Consistently delivered quality data science work'),

(12,2,'2025-01-01','2025-12-31',3.9,'Meets Expectations',
 'Good financial operations knowledge',
 'Improve reporting accuracy',
 'Handled finance responsibilities effectively'),

(14,6,'2025-01-01','2025-12-31',4.1,'Exceeds Expectations',
 'Strong technical support skills',
 'Improve documentation',
 'Performed well in support activities'),

(16,9,'2025-01-01','2025-12-31',3.8,'Meets Expectations',
 'Good testing discipline',
 'Improve automation skills',
 'Met expected QA responsibilities'),

(18,7,'2025-01-01','2025-12-31',4.2,'Exceeds Expectations',
 'Strong data science and API knowledge',
 'Improve system design',
 'Successfully handled assigned technical responsibilities');
 select * from performance_reviews;
 -- Table 14
 CREATE TABLE employee_skills (
    employee_skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    skill_name VARCHAR(100) NOT NULL,
    skill_category VARCHAR(50) NOT NULL,
    proficiency_level VARCHAR(20) NOT NULL
        CHECK(proficiency_level IN
        ('Beginner','Intermediate','Advanced','Expert')),
    years_of_experience DECIMAL(4,1)
        CHECK(years_of_experience >= 0),
    last_used_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id,skill_name)
);

INSERT INTO employee_skills
(employee_id,skill_name,skill_category,
 proficiency_level,years_of_experience,last_used_date)
VALUES
(1,'IT Infrastructure','Infrastructure','Expert',8.0,'2026-08-20'),
(1,'Network Security','Security','Advanced',6.0,'2026-08-20'),

(2,'Financial Analysis','Finance','Expert',7.0,'2026-08-18'),
(2,'Excel','Analytics','Advanced',8.0,'2026-08-20'),

(3,'Java','Programming','Advanced',5.0,'2026-08-20'),
(3,'PostgreSQL','Database','Advanced',4.0,'2026-08-20'),

(7,'SQL','Database','Advanced',5.0,'2026-08-20'),
(7,'Power BI','Analytics','Advanced',4.0,'2026-08-18'),

(8,'React','Frontend','Advanced',4.0,'2026-08-19'),
(8,'JavaScript','Programming','Advanced',5.0,'2026-08-19'),

(9,'Selenium','Testing','Intermediate',3.0,'2026-08-18'),
(9,'Manual Testing','Testing','Advanced',4.0,'2026-08-19'),

(10,'Python','Programming','Advanced',4.0,'2026-08-17'),
(10,'Machine Learning','Data Science','Advanced',3.0,'2026-08-17'),

(14,'Technical Support','Support','Advanced',4.0,'2026-08-20'),
(14,'Network Troubleshooting','Infrastructure','Advanced',4.0,'2026-08-20'),

(15,'Linux','Infrastructure','Advanced',5.0,'2026-08-20'),
(15,'Network Administration','Infrastructure','Advanced',5.0,'2026-08-20'),

(16,'Selenium','Testing','Intermediate',2.0,'2026-08-16'),
(16,'Manual Testing','Testing','Advanced',3.0,'2026-08-19'),

(17,'Java','Programming','Expert',7.0,'2026-08-15'),
(17,'System Design','Architecture','Advanced',5.0,'2026-08-18'),

(18,'Python','Programming','Advanced',4.0,'2026-08-18'),
(18,'REST API','Backend','Advanced',4.0,'2026-08-18');
select * from employee_skills;
-- Table 15
CREATE TABLE project_expenses (
    expense_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL
        REFERENCES projects(project_id)
        ON DELETE CASCADE,
    expense_category VARCHAR(50) NOT NULL,
    expense_description VARCHAR(200),
    expense_amount DECIMAL(12,2) NOT NULL
        CHECK(expense_amount > 0),
    expense_date DATE NOT NULL,
    approved_by INTEGER
        REFERENCES employees(employee_id),
    payment_status VARCHAR(20) NOT NULL
        CHECK(payment_status IN
        ('Pending','Approved','Paid','Rejected')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_expenses
(project_id,expense_category,expense_description,
 expense_amount,expense_date,approved_by,payment_status)
VALUES
(1,'Software','Enterprise software license',
 125000,'2023-03-10',1,'Paid'),

(1,'Infrastructure','Development server cost',
 85000,'2023-04-15',1,'Paid'),

(2,'Cloud Services','Analytics cloud infrastructure',
 95000,'2024-04-20',1,'Paid'),

(2,'Software','BI platform subscription',
 65000,'2024-06-05',1,'Paid'),

(3,'Infrastructure','E-commerce hosting services',
 120000,'2024-09-10',3,'Paid'),

(3,'Payment Gateway','Payment gateway integration cost',
 75000,'2024-10-12',3,'Paid'),

(4,'Cloud Services','Cloud migration infrastructure',
 250000,'2025-04-10',1,'Paid'),

(4,'Consulting','Cloud architecture consulting',
 145000,'2025-06-20',1,'Paid'),

(5,'Security','Security testing services',
 110000,'2025-08-15',1,'Paid'),

(5,'Cloud Services','Banking application cloud services',
 185000,'2025-10-10',1,'Approved'),

(6,'AI Services','AI platform and API usage',
 135000,'2025-11-10',1,'Paid'),

(6,'Software','Customer support platform license',
 85000,'2026-01-15',1,'Paid'),

(7,'Security','Vulnerability assessment tools',
 95000,'2026-04-12',1,'Paid'),

(7,'Consulting','Cybersecurity consulting',
 120000,'2026-05-18',1,'Approved'),

(8,'Testing','Quality testing tools and licenses',
 55000,'2026-05-20',1,'Pending');
 select * from project_expenses;
 --Table 16
 CREATE TABLE training_certifications (
    training_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL
        REFERENCES employees(employee_id),
    training_name VARCHAR(150) NOT NULL,
    training_type VARCHAR(30) NOT NULL
        CHECK(training_type IN
        ('Training','Certification','Workshop')),
    provider VARCHAR(100),
    start_date DATE NOT NULL,
    completion_date DATE,
    certification_name VARCHAR(150),
    training_status VARCHAR(20) NOT NULL
        CHECK(training_status IN
        ('Enrolled','In Progress','Completed','Expired')),
    score DECIMAL(5,2)
        CHECK(score IS NULL OR
        (score >= 0 AND score <= 100)),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK(completion_date IS NULL
        OR completion_date >= start_date),
    CHECK(
        (training_status = 'Completed'
        AND completion_date IS NOT NULL)
        OR
        (training_status IN ('Enrolled','In Progress')
        AND completion_date IS NULL)
        OR
        training_status = 'Expired'
    )
);

INSERT INTO training_certifications
(employee_id,training_name,training_type,provider,
 start_date,completion_date,certification_name,
 training_status,score)
VALUES
(3,'Advanced Java Development','Training','Tech Academy',
 '2024-02-01','2024-03-15',NULL,'Completed',92),

(7,'Data Analytics with Python','Certification','DataCamp',
 '2024-05-10','2024-07-20',
 'Python Data Analytics Certificate','Completed',88),

(10,'Machine Learning Fundamentals','Certification','Coursera',
 '2025-03-01','2025-05-10',
 'Machine Learning Certificate','Completed',89),

(8,'Modern React Development','Training','Udemy Business',
 '2025-01-10','2025-02-25',NULL,'Completed',94),

(9,'Automation Testing with Selenium','Training','Internal Academy',
 '2025-03-01','2025-04-15',NULL,'Completed',90),

(14,'Technical Support Operations','Training','Internal Academy',
 '2025-06-15','2025-07-20',NULL,'Completed',87),

(15,'Advanced Network Administration','Certification','Cisco',
 '2025-06-15','2025-08-20',
 'Network Administration Certificate','Completed',87),

(16,'Automation Testing Advanced','Workshop','Internal Academy',
 '2025-09-01','2025-09-10',NULL,'Completed',90),

(17,'Advanced Software Architecture','Workshop','Tech Academy',
 '2026-02-10','2026-02-15',NULL,'Completed',85),

(18,'Data Science and API Development','Training','Internal Academy',
 '2026-04-01',NULL,NULL,'In Progress',NULL),

(1,'Cloud Infrastructure Management','Training','AWS Training',
 '2026-07-01',NULL,NULL,'In Progress',NULL);
select * from training_certifications;
--Table 17
CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER
        REFERENCES employees(employee_id),
    action_type VARCHAR(30) NOT NULL
        CHECK(action_type IN
        ('INSERT','UPDATE','DELETE',
         'LOGIN','LOGOUT','ACCESS')),
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    action_description TEXT,
    ip_address VARCHAR(45),
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs
(employee_id,action_type,table_name,record_id,
 action_description,ip_address,action_timestamp)
VALUES
(1,'LOGIN','employees',1,
 'IT manager logged into enterprise system',
 '192.168.1.10','2026-08-20 09:00:00'),

(1,'UPDATE','employees',5,
 'Updated employee contact information',
 '192.168.1.10','2026-08-20 09:15:00'),

(7,'ACCESS','projects',4,
 'Accessed cloud migration project details',
 '192.168.1.25','2026-08-20 09:30:00'),

(3,'INSERT','project_tasks',20,
 'Created security monitoring task',
 '192.168.1.20','2026-08-20 10:00:00'),

(7,'UPDATE','projects',2,
 'Reviewed customer analytics project information',
 '192.168.1.25','2026-08-20 10:20:00'),

(8,'LOGIN','employees',8,
 'Employee logged into enterprise system',
 '192.168.1.30','2026-08-20 10:30:00'),

(10,'ACCESS','support_tickets',4,
 'Accessed support ticket information',
 '192.168.1.35','2026-08-20 11:00:00'),

(14,'UPDATE','support_tickets',6,
 'Updated network incident ticket',
 '192.168.1.40','2026-08-20 11:30:00'),

(15,'ACCESS','employee_assets',14,
 'Reviewed assigned employee asset',
 '192.168.1.45','2026-08-20 12:00:00'),

(1,'UPDATE','support_tickets',10,
 'Updated server monitoring ticket',
 '192.168.1.10','2026-08-20 12:30:00'),

(20,'LOGIN','employees',20,
 'Employee logged into enterprise system',
 '192.168.1.55','2026-08-20 13:00:00'),

(1,'LOGOUT','employees',1,
 'IT manager logged out of enterprise system',
 '192.168.1.10','2026-08-20 18:00:00');
 select * from audit_logs;

 --JOIN PRACTICE 1
 select e.employee_id, e.employee_code, e.first_name, e.last_name,
 	 d.department_name
	 from employees e
	 join 
	 departments d
	 on e.department_id = d.department_id;
-- qs 2
select e.employee_id, e.employee_code, e.first_name, e.last_name,
	d.designation_name
	from employees e
	inner join
	designations d
	on e.designation_id = d.designation_id;
-- qs 3
select e.employee_code, e.first_name, e.last_name, d.department_name, des.designation_name
from employees e
inner join
departments d
on e.department_id = d.department_id
inner join 
designations des
on e.designation_id = des.designation_id;
--qs 4
-- 4. Employee + Manager
SELECT
    e.employee_code,
    e.first_name, e.last_name AS employee_name,
    m.first_name, m.last_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
--QS 5
SELECT
    e.employee_code,
    e.first_name || ' ' || e.last_name AS employee_name,
    p.project_name,
    ep.assignment_status
FROM employees e
INNER JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
INNER JOIN projects p
    ON ep.project_id = p.project_id;
-- 6. Project + Tasks
SELECT
    p.project_name,
    pt.task_name,
    pt.task_status,
    pt.assigned_date,
    pt.due_date
FROM projects p
INNER JOIN project_tasks pt
    ON p.project_id = pt.project_id;
-- 7. Employee + Attendance
SELECT e.employee_code, e.first_name, e.last_name AS employee_name,
    a.attendance_date,
    a.attendance_status
FROM employees e
INNER JOIN attendance a
    ON e.employee_id = a.employee_id;
-- 8. Employee + Leave
SELECT
    e.employee_code,
    e.first_name, e.last_name AS employee_name,
    l.leave_type,
    l.start_date,
    l.end_date,
    l.leave_status
FROM employees e
INNER JOIN leaves l
    ON e.employee_id = l.employee_id;
-- 9. Employee + Assets
SELECT
    e.employee_code, e.first_name, e.last_name AS employee_name,
    a.asset_code,
    a.asset_type,
    a.asset_status
FROM employees e
INNER JOIN employee_assets ea
    ON e.employee_id = ea.employee_id
INNER JOIN assets a
    ON ea.asset_id = a.asset_id;
-- 10. Employee + Support Tickets
SELECT
    e.employee_code,
    e.first_name, e.last_name AS employee_name,
    s.ticket_number,
    s.ticket_subject,
    s.ticket_status
FROM employees e
INNER JOIN support_tickets s
    ON e.employee_id = s.assigned_to;

-- Part 2 — GROUP BY / HAVING
-- 11. Employees per department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;
-- Q12 — Department-wise Employee Count
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;
-- Q13 — Departments having more than 2 Employees
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 2;
-- Q14 — Project-wise Team Size
SELECT
    p.project_name,
    COUNT(ep.employee_id) AS team_size
FROM projects p
INNER JOIN employee_projects ep
    ON p.project_id = ep.project_id
GROUP BY p.project_id, p.project_name
ORDER BY team_size DESC;
--Q15 — Project-wise Total Expense
SELECT
    p.project_name,
    SUM(pe.expense_amount) AS total_expense
FROM projects p
INNER JOIN project_expenses pe
    ON p.project_id = pe.project_id
GROUP BY p.project_id, p.project_name
ORDER BY total_expense DESC;

-- Q16 — যেসব employee কোনো project-এ assigned আছে
SELECT
    e.employee_code,
    e.first_name,
    e.last_name
FROM employees e
WHERE e.employee_id IN (
    SELECT employee_id
    FROM employee_projects
);
-- Q17 — যেসব employee কোনো project-এ assigned নেই
SELECT
    e.employee_code,
    e.first_name,
    e.last_name
FROM employees e
WHERE e.employee_id NOT IN (
    SELECT employee_id
    FROM employee_projects
);
-- Q18 — যেসব project-এ 2 জনের বেশি employee আছে
SELECT
    p.project_name
FROM projects p
WHERE p.project_id IN (
    SELECT project_id
    FROM employee_projects
    GROUP BY project_id
    HAVING COUNT(employee_id) > 2
);
--Q19 — যেসব project-এর expense আছে
SELECT
    p.project_name
FROM projects p
WHERE p.project_id IN (
    SELECT project_id
    FROM project_expenses
);

--Q20 — Department-wise employee count
WITH department_employee_count AS (
    SELECT
        department_id,
        COUNT(employee_id) AS employee_count
    FROM employees
    GROUP BY department_id
)
SELECT
    d.department_name,
    dec.employee_count
FROM department_employee_count dec
INNER JOIN departments d
    ON dec.department_id = d.department_id
ORDER BY dec.employee_count DESC;
--Q21 — Project-wise team size
WITH project_team AS (
    SELECT
        project_id,
        COUNT(employee_id) AS team_size
    FROM employee_projects
    GROUP BY project_id
)
SELECT
    p.project_name,
    pt.team_size
FROM project_team pt
INNER JOIN projects p
    ON pt.project_id = p.project_id
ORDER BY pt.team_size DESC;
--Q22 — Project-wise total expense
--এখানে verified expense_amount ব্যবহার করছি:
WITH project_cost AS (
    SELECT
        project_id,
        SUM(expense_amount) AS total_expense
    FROM project_expenses
    GROUP BY project_id
)
SELECT
    p.project_name,
    pc.total_expense
FROM project_cost pc
INNER JOIN projects p
    ON pc.project_id = p.project_id
ORDER BY pc.total_expense DESC;
-- Q23 — Project expense count
WITH expense_count AS (
    SELECT
        project_id,
        COUNT(*) AS number_of_expenses
    FROM project_expenses
    GROUP BY project_id
)
SELECT
    p.project_name,
    ec.number_of_expenses
FROM expense_count ec
INNER JOIN projects p
    ON ec.project_id = p.project_id
ORDER BY ec.number_of_expenses DESC;

--PART 5 — WINDOW FUNCTIONS
--এখানে এবার salary ব্যবহার করছি না, কারণ তোমার employees table-এ salary column নেই।
--Q24 — Project team-size ranking
SELECT
    p.project_name,
    COUNT(ep.employee_id) AS team_size,
    RANK() OVER (
        ORDER BY COUNT(ep.employee_id) DESC
    ) AS team_size_rank
FROM projects p
INNER JOIN employee_projects ep
    ON p.project_id = ep.project_id
GROUP BY p.project_id, p.project_name;
--Q25 — Project expense ranking
SELECT
    p.project_name,
    SUM(pe.expense_amount) AS total_expense,
    RANK() OVER (
        ORDER BY SUM(pe.expense_amount) DESC
    ) AS expense_rank
FROM projects p
INNER JOIN project_expenses pe
    ON p.project_id = pe.project_id
GROUP BY p.project_id, p.project_name;
-- Q26 — Running project expense
SELECT
    project_id,
    expense_date,
    expense_amount,
    SUM(expense_amount) OVER (
        PARTITION BY project_id
        ORDER BY expense_date
    ) AS running_expense
FROM project_expenses
ORDER BY project_id, expense_date;
-- Q27 — Expense row number within each project
SELECT
    project_id,
    expense_date,
    expense_amount,
    ROW_NUMBER() OVER (
        PARTITION BY project_id
        ORDER BY expense_date
    ) AS expense_number
FROM project_expenses;

--PART 6 — VIEWS
--এগুলো project-এর reusable reporting layer।
--Q28 — Employee Directory View
CREATE OR REPLACE VIEW vw_employee_directory AS
SELECT
    e.employee_id,
    e.employee_code,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.department_name,
    des.designation_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
INNER JOIN designations des
    ON e.designation_id = des.designation_id;
SELECT * FROM vw_employee_directory;
-- Q29 — Project Team Summary View
CREATE OR REPLACE VIEW vw_project_team_summary AS
SELECT
    p.project_id,
    p.project_name,
    COUNT(ep.employee_id) AS team_size
FROM projects p
LEFT JOIN employee_projects ep
    ON p.project_id = ep.project_id
GROUP BY p.project_id, p.project_name;
SELECT * FROM vw_project_team_summary;
-- Q30 — Project Expense Summary View
CREATE OR REPLACE VIEW vw_project_expense_summary AS
SELECT
    p.project_id,
    p.project_name,
    SUM(pe.expense_amount) AS total_expense
FROM projects p
INNER JOIN project_expenses pe
    ON p.project_id = pe.project_id
GROUP BY p.project_id, p.project_name;
SELECT * FROM vw_project_expense_summary;

-- PART 7 — SQL FUNCTIONS
-- Q31 — Get total expense of a project
-- project_expenses.expense_amount ব্যবহার করছি—এটাই আমাদের actual column।
CREATE OR REPLACE FUNCTION get_project_total_expense(p_project_id INT)
RETURNS NUMERIC
LANGUAGE SQL
AS $$
    SELECT COALESCE(SUM(expense_amount), 0)
    FROM project_expenses
    WHERE project_id = p_project_id;
$$;
SELECT get_project_total_expense(1);
-- Q32 — Get employee count of a department
CREATE OR REPLACE FUNCTION get_department_employee_count(p_department_id INT)
RETURNS BIGINT
LANGUAGE SQL
AS $$
    SELECT COUNT(*)
    FROM employees
    WHERE department_id = p_department_id;
$$;
SELECT get_department_employee_count(1);
--Q33 — Get project team size
CREATE OR REPLACE FUNCTION get_project_team_size(p_project_id INT)
RETURNS BIGINT
LANGUAGE SQL
AS $$
    SELECT COUNT(*)
    FROM employee_projects
    WHERE project_id = p_project_id;
$$;
SELECT get_project_team_size(1);
--⚙️ PART 8 — STORED PROCEDURE
--Q34 — Update Project Status
--Company-তে project status change করার জন্য procedure।
CREATE OR REPLACE PROCEDURE update_project_status(
    p_project_id INT,
    p_new_status VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE projects
    SET project_status = p_new_status
    WHERE project_id = p_project_id;
END;
$$;
--Test করার আগে current status দেখো:
SELECT project_id, project_name, project_status
FROM projects
WHERE project_id = 7;

CALL update_project_status(7, 'In Progress');
-- verify:
SELECT project_id, project_name, project_status
FROM projects
WHERE project_id = 7;
--🎯 PART 9 — TRIGGER
--এবার একটা real business rule বানাব।
--Project expense কখনো 0 বা negative হওয়া উচিত নয়।
--Q35 — Prevent Invalid Project Expense
CREATE OR REPLACE FUNCTION validate_project_expense()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.expense_amount <= 0 THEN
        RAISE EXCEPTION 'Expense amount must be greater than zero';
    END IF;

    RETURN NEW;
END;
$$;
-- তারপর trigger:
CREATE TRIGGER trg_validate_project_expense
BEFORE INSERT OR UPDATE
ON project_expenses
FOR EACH ROW
EXECUTE FUNCTION validate_project_expense();
--Test করার দরকার নেই invalid data দিয়ে।
--Structure তৈরি হয়েছে কিনা check:
SELECT trigger_name
FROM information_schema.triggers
WHERE event_object_table = 'project_expenses';
--📊 PART 10 — REAL BUSINESS ANALYTICS
--এগুলো portfolio-এর জন্য খুব important।
--Q36 — Projects with their team size and total expense
SELECT
    p.project_name,
    COUNT(DISTINCT ep.employee_id) AS team_size,
    COALESCE(SUM(pe.expense_amount), 0) AS total_expense
FROM projects p
LEFT JOIN employee_projects ep
    ON p.project_id = ep.project_id
LEFT JOIN project_expenses pe
    ON p.project_id = pe.project_id
GROUP BY p.project_id, p.project_name
ORDER BY total_expense DESC;
--Q37 — Department-wise number of employees and projects
SELECT
    d.department_name,
    COUNT(DISTINCT e.employee_id) AS employee_count,
    COUNT(DISTINCT ep.project_id) AS project_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
LEFT JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;
--Q38 — Projects with their tasks
SELECT
    p.project_name,
    COUNT(pt.task_id) AS total_tasks,
    COUNT(
        CASE
            WHEN pt.task_status = 'Completed'
            THEN 1
        END
    ) AS completed_tasks
FROM projects p
LEFT JOIN project_tasks pt
    ON p.project_id = pt.project_id
GROUP BY p.project_id, p.project_name
ORDER BY total_tasks DESC;
--Q39 — Support ticket status summary
SELECT
    ticket_status,
    COUNT(*) AS ticket_count
FROM support_tickets
GROUP BY ticket_status
ORDER BY ticket_count DESC;
--Q40 — Employee-wise assigned assets
SELECT
    e.employee_code,
    e.first_name, e.last_name AS employee_name,
    COUNT(ea.asset_id) AS assigned_asset_count
FROM employees e
LEFT JOIN employee_assets ea
    ON e.employee_id = ea.employee_id
GROUP BY
    e.employee_id,
    e.employee_code,
    e.first_name,
    e.last_name
ORDER BY assigned_asset_count DESC;
--📈 PART 11 — ADVANCED ANALYTICS
--Q41 — Project expense vs budget
--এটা interview-এ explain করার মতো query।
SELECT
    p.project_name,
    p.budget,
    COALESCE(SUM(pe.expense_amount), 0) AS total_expense,
    p.budget - COALESCE(SUM(pe.expense_amount), 0) AS remaining_budget
FROM projects p
LEFT JOIN project_expenses pe
    ON p.project_id = pe.project_id
GROUP BY p.project_id, p.project_name, p.budget
ORDER BY remaining_budget;
--Q42 — Employees with their project count
SELECT
    e.employee_code,
    e.first_name || ' ' || e.last_name AS employee_name,
    COUNT(ep.project_id) AS project_count
FROM employees e
LEFT JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
GROUP BY
    e.employee_id,
    e.employee_code,
    e.first_name,
    e.last_name
ORDER BY project_count DESC;
--Q43 — Task completion percentage by project
SELECT
    p.project_name,
    COUNT(pt.task_id) AS total_tasks,
    COUNT(
        CASE
            WHEN pt.task_status = 'Completed'
            THEN 1
        END
    ) AS completed_tasks,
    ROUND(
        100.0 *
        COUNT(
            CASE
                WHEN pt.task_status = 'Completed'
                THEN 1
            END
        ) / NULLIF(COUNT(pt.task_id), 0),
        2
    ) AS completion_percentage
FROM projects p
LEFT JOIN project_tasks pt
    ON p.project_id = pt.project_id
GROUP BY p.project_id, p.project_name
ORDER BY completion_percentage DESC;
-- Q44 — Leave status analysis
SELECT
    leave_status,
    COUNT(*) AS leave_count
FROM leaves
GROUP BY leave_status
ORDER BY leave_count DESC;
Q45 — Employee project workload
SELECT
    e.employee_code,
    e.first_name || ' ' || e.last_name AS employee_name,
    COUNT(DISTINCT ep.project_id) AS project_count,
    COUNT(DISTINCT pt.task_id) AS task_count
FROM employees e
LEFT JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
LEFT JOIN project_tasks pt
    ON ep.project_id = pt.project_id
GROUP BY
    e.employee_id,
    e.employee_code,
    e.first_name,
    e.last_name
ORDER BY project_count DESC, task_count DESC;
--🧪 PART 12 — FINAL VALIDATION
 --শেষে database-এর overall consistency check করব।
--Q46 — Check orphan employee-project records
SELECT ep.*
FROM employee_projects ep
LEFT JOIN employees e
    ON ep.employee_id = e.employee_id
WHERE e.employee_id IS NULL;
--Expected: 0 rows.
--Q47 — Check orphan project-expense records
SELECT pe.*
FROM project_expenses pe
LEFT JOIN projects p
    ON pe.project_id = p.project_id
WHERE p.project_id IS NULL;
--Expected: 0 rows.
--Q48 — Check orphan project-task records
SELECT pt.*
FROM project_tasks pt
LEFT JOIN projects p
    ON pt.project_id = p.project_id
WHERE p.project_id IS NULL;

