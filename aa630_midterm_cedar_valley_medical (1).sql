-- ============================================================
--  Cedar Valley Medical Group — MySQL Database
--  For MBA SQL Midterm Group Project
--  Tables: Departments, Doctors, Patients, Appointments, Billing
-- ============================================================

DROP DATABASE IF EXISTS cedar_valley_medical;
CREATE DATABASE cedar_valley_medical;
USE cedar_valley_medical;

SET FOREIGN_KEY_CHECKS = 0;

-- ── Table 1: Departments ──────────────────────────────────────
CREATE TABLE Departments (
    department_id   INT          NOT NULL,
    department_name VARCHAR(60)  NOT NULL,
    floor_number    INT,
    PRIMARY KEY (department_id)
);

-- ── Table 2: Doctors ──────────────────────────────────────────
CREATE TABLE Doctors (
    doctor_id     INT           NOT NULL,
    first_name    VARCHAR(50)   NOT NULL,
    last_name     VARCHAR(50)   NOT NULL,
    specialty     VARCHAR(100),
    department_id INT,
    hire_date     DATE,
    hourly_rate   DECIMAL(8,2),
    PRIMARY KEY (doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- ── Table 3: Patients ─────────────────────────────────────────
CREATE TABLE Patients (
    patient_id         INT          NOT NULL,
    first_name         VARCHAR(50)  NOT NULL,
    last_name          VARCHAR(50)  NOT NULL,
    date_of_birth      DATE,
    gender             CHAR(1),
    city               VARCHAR(60),
    state              CHAR(2),
    insurance_provider VARCHAR(100),
    registration_date  DATE,
    PRIMARY KEY (patient_id)
);

-- ── Table 4: Appointments ─────────────────────────────────────
CREATE TABLE Appointments (
    appointment_id   INT          NOT NULL,
    patient_id       INT,
    doctor_id        INT,
    appointment_date DATE,
    appointment_type VARCHAR(60),
    status           VARCHAR(20),
    PRIMARY KEY (appointment_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

-- ── Table 5: Billing ──────────────────────────────────────────
CREATE TABLE Billing (
    billing_id        INT            NOT NULL,
    appointment_id    INT,
    amount_charged    DECIMAL(8,2),
    amount_paid       DECIMAL(8,2),
    insurance_covered DECIMAL(8,2),
    payment_date      DATE,
    payment_method    VARCHAR(30),
    PRIMARY KEY (billing_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

SET FOREIGN_KEY_CHECKS = 1;

-- ── INSERT: Departments ───────────────────────────────────────
INSERT INTO Departments VALUES (1, 'General Practice', 1);
INSERT INTO Departments VALUES (2, 'Cardiology', 2);
INSERT INTO Departments VALUES (3, 'Orthopedics', 3);
INSERT INTO Departments VALUES (4, 'Pediatrics', 1);
INSERT INTO Departments VALUES (5, 'Dermatology', 4);

-- ── INSERT: Doctors ────────────────────────────────────────────
INSERT INTO Doctors VALUES (1, 'James', 'Harrison', 'General Medicine', 1, '2015-03-15', 220.0);
INSERT INTO Doctors VALUES (2, 'Linda', 'Chen', 'Family Medicine', 1, '2018-07-01', 210.0);
INSERT INTO Doctors VALUES (3, 'Robert', 'Patel', 'Internal Medicine', 1, '2012-11-20', 235.0);
INSERT INTO Doctors VALUES (4, 'Susan', 'Williams', 'Cardiologist', 2, '2010-05-14', 380.0);
INSERT INTO Doctors VALUES (5, 'Michael', 'Torres', 'Cardiologist', 2, '2016-09-22', 365.0);
INSERT INTO Doctors VALUES (6, 'Angela', 'Kim', 'Cardiac Specialist', 2, '2013-01-08', 420.0);
INSERT INTO Doctors VALUES (7, 'David', 'Nguyen', 'Orthopedic Surgeon', 3, '2014-06-30', 350.0);
INSERT INTO Doctors VALUES (8, 'Patricia', 'Martinez', 'Sports Medicine', 3, '2019-02-17', 295.0);
INSERT INTO Doctors VALUES (9, 'Thomas', 'Brown', 'Orthopedics', 3, '2011-08-05', 340.0);
INSERT INTO Doctors VALUES (10, 'Maria', 'Garcia', 'Pediatrician', 4, '2017-04-12', 260.0);
INSERT INTO Doctors VALUES (11, 'Christopher', 'Lee', 'Pediatrician', 4, '2020-10-28', 245.0);
INSERT INTO Doctors VALUES (12, 'Jennifer', 'Wilson', 'Child Specialist', 4, '2015-12-03', 255.0);
INSERT INTO Doctors VALUES (13, 'Kevin', 'Anderson', 'Dermatologist', 5, '2016-03-19', 290.0);
INSERT INTO Doctors VALUES (14, 'Michelle', 'Taylor', 'Dermatologist', 5, '2021-08-14', 275.0);
INSERT INTO Doctors VALUES (15, 'Daniel', 'White', 'Skin Specialist', 5, '2013-11-07', 305.0);

-- ── INSERT: Patients (80 patients) ────────────────────────────
INSERT INTO Patients VALUES (1, 'Linda', 'Johnson', '1981-04-08', 'F', 'Aurora', 'IL', 'Blue Cross Blue Shield', '2020-10-14');
INSERT INTO Patients VALUES (2, 'John', 'Johnson', '2005-04-08', 'M', 'Waukegan', 'IL', 'Self-Pay', '2020-09-07');
INSERT INTO Patients VALUES (3, 'Kimberly', 'Ramirez', '1988-08-19', 'F', 'Elgin', 'IL', 'Blue Cross Blue Shield', '2021-12-14');
INSERT INTO Patients VALUES (4, 'Christopher', 'Jackson', '1997-04-25', 'M', 'Joliet', 'IL', 'Blue Cross Blue Shield', '2020-07-04');
INSERT INTO Patients VALUES (5, 'Nancy', 'White', '1983-01-24', 'F', 'Peoria', 'IL', 'Medicaid', '2020-07-03');
INSERT INTO Patients VALUES (6, 'Paul', 'Martin', '1970-10-07', 'M', 'Naperville', 'IL', 'Blue Cross Blue Shield', '2021-05-03');
INSERT INTO Patients VALUES (7, 'Jessica', 'Miller', '1968-05-15', 'F', 'Joliet', 'IL', 'Aetna', '2022-06-07');
INSERT INTO Patients VALUES (8, 'Thomas', 'Jones', '1995-09-24', 'M', 'Rockford', 'IL', 'Aetna', '2023-07-09');
INSERT INTO Patients VALUES (9, 'Kimberly', 'Taylor', '1975-01-08', 'F', 'Chicago', 'IL', 'United Health', '2023-05-03');
INSERT INTO Patients VALUES (10, 'Richard', 'Nguyen', '1976-04-21', 'M', 'Peoria', 'IL', 'Cigna', '2023-03-09');
INSERT INTO Patients VALUES (11, 'Barbara', 'Thomas', '1945-09-09', 'F', 'Cicero', 'IL', 'Cigna', '2023-06-08');
INSERT INTO Patients VALUES (12, 'William', 'King', '1953-02-25', 'M', 'Chicago', 'IL', 'Blue Cross Blue Shield', '2021-11-06');
INSERT INTO Patients VALUES (13, 'Margaret', 'Flores', '2008-07-13', 'F', 'Cicero', 'IL', 'Medicare', '2022-09-28');
INSERT INTO Patients VALUES (14, 'James', 'Davis', '1948-05-25', 'M', 'Joliet', 'IL', 'Blue Cross Blue Shield', '2022-07-06');
INSERT INTO Patients VALUES (15, 'Sandra', 'Smith', '1983-09-25', 'F', 'Aurora', 'IL', 'Medicare', '2020-11-10');
INSERT INTO Patients VALUES (16, 'Steven', 'Flores', '1991-03-12', 'M', 'Aurora', 'IL', 'Medicaid', '2020-10-11');
INSERT INTO Patients VALUES (17, 'Ashley', 'Johnson', '2002-06-27', 'F', 'Elgin', 'IL', 'Aetna', '2020-04-19');
INSERT INTO Patients VALUES (18, 'Robert', 'Garcia', '1954-02-25', 'M', 'Waukegan', 'IL', 'Blue Cross Blue Shield', '2021-11-16');
INSERT INTO Patients VALUES (19, 'Kimberly', 'Hernandez', '1983-09-28', 'F', 'Cicero', 'IL', 'Cigna', '2021-09-25');
INSERT INTO Patients VALUES (20, 'Richard', 'Lee', '1965-11-21', 'M', 'Joliet', 'IL', 'Cigna', '2023-02-08');
INSERT INTO Patients VALUES (21, 'Jessica', 'Jones', '1973-01-19', 'F', 'Waukegan', 'IL', 'Aetna', '2021-01-03');
INSERT INTO Patients VALUES (22, 'John', 'Taylor', '2008-01-28', 'M', 'Joliet', 'IL', 'Blue Cross Blue Shield', '2021-05-22');
INSERT INTO Patients VALUES (23, 'Ashley', 'Anderson', '1947-03-24', 'F', 'Cicero', 'IL', 'Medicaid', '2023-04-26');
INSERT INTO Patients VALUES (24, 'Donald', 'Ramirez', '1992-02-04', 'M', 'Springfield', 'IL', 'Cigna', '2023-07-15');
INSERT INTO Patients VALUES (25, 'Patricia', 'Miller', '2009-07-24', 'F', 'Joliet', 'IL', 'Blue Cross Blue Shield', '2021-04-07');
INSERT INTO Patients VALUES (26, 'Paul', 'Robinson', '1999-07-06', 'M', 'Elgin', 'IL', 'Medicare', '2021-02-15');
INSERT INTO Patients VALUES (27, 'Kimberly', 'Miller', '2010-11-18', 'F', 'Chicago', 'IL', 'Blue Cross Blue Shield', '2021-03-14');
INSERT INTO Patients VALUES (28, 'Donald', 'Young', '1989-07-02', 'M', 'Aurora', 'IL', 'Cigna', '2020-07-09');
INSERT INTO Patients VALUES (29, 'Sandra', 'Martin', '1962-12-24', 'F', 'Waukegan', 'IL', 'Medicare', '2021-04-10');
INSERT INTO Patients VALUES (30, 'Richard', 'Brown', '1942-12-18', 'M', 'Chicago', 'IL', 'United Health', '2020-01-19');
INSERT INTO Patients VALUES (31, 'Ashley', 'King', '1949-03-02', 'F', 'Waukegan', 'IL', 'Blue Cross Blue Shield', '2021-02-20');
INSERT INTO Patients VALUES (32, 'Robert', 'Thomas', '1965-02-19', 'M', 'Rockford', 'IL', 'Medicaid', '2020-10-03');
INSERT INTO Patients VALUES (33, 'Margaret', 'Hill', '1944-09-11', 'F', 'Elgin', 'IL', 'Aetna', '2022-04-09');
INSERT INTO Patients VALUES (34, 'Matthew', 'Rodriguez', '1978-08-11', 'M', 'Naperville', 'IL', 'Blue Cross Blue Shield', '2023-10-19');
INSERT INTO Patients VALUES (35, 'Linda', 'Jones', '1948-04-17', 'F', 'Elgin', 'IL', 'Blue Cross Blue Shield', '2022-02-08');
INSERT INTO Patients VALUES (36, 'Daniel', 'Martin', '1996-08-27', 'M', 'Waukegan', 'IL', 'United Health', '2020-11-27');
INSERT INTO Patients VALUES (37, 'Kimberly', 'Lee', '2003-03-09', 'F', 'Naperville', 'IL', 'Blue Cross Blue Shield', '2021-05-10');
INSERT INTO Patients VALUES (38, 'Kenneth', 'Anderson', '1973-04-22', 'M', 'Elgin', 'IL', 'Medicare', '2023-05-28');
INSERT INTO Patients VALUES (39, 'Patricia', 'Garcia', '1962-05-02', 'F', 'Chicago', 'IL', 'United Health', '2021-11-09');
INSERT INTO Patients VALUES (40, 'David', 'Robinson', '1946-12-14', 'M', 'Waukegan', 'IL', 'Blue Cross Blue Shield', '2020-02-23');
INSERT INTO Patients VALUES (41, 'Barbara', 'Scott', '2012-06-19', 'F', 'Waukegan', 'IL', 'Aetna', '2023-03-02');
INSERT INTO Patients VALUES (42, 'Charles', 'Harris', '2011-06-07', 'M', 'Rockford', 'IL', 'Blue Cross Blue Shield', '2022-09-28');
INSERT INTO Patients VALUES (43, 'Margaret', 'Green', '1997-04-28', 'F', 'Aurora', 'IL', 'Aetna', '2023-01-06');
INSERT INTO Patients VALUES (44, 'Christopher', 'Ramirez', '1985-05-06', 'M', 'Naperville', 'IL', 'Cigna', '2020-08-08');
INSERT INTO Patients VALUES (45, 'Susan', 'Walker', '1972-05-27', 'F', 'Rockford', 'IL', 'Aetna', '2020-11-07');
INSERT INTO Patients VALUES (46, 'Matthew', 'Thompson', '1981-02-25', 'M', 'Elgin', 'IL', 'United Health', '2023-11-27');
INSERT INTO Patients VALUES (47, 'Kimberly', 'Thompson', '2013-02-09', 'F', 'Aurora', 'IL', 'Medicaid', '2022-01-04');
INSERT INTO Patients VALUES (48, 'Kenneth', 'Lewis', '1972-12-26', 'M', 'Joliet', 'IL', 'Cigna', '2020-07-19');
INSERT INTO Patients VALUES (49, 'Susan', 'Moore', '2011-12-14', 'F', 'Chicago', 'IL', 'Medicare', '2021-06-14');
INSERT INTO Patients VALUES (50, 'Robert', 'Thompson', '1976-11-28', 'M', 'Naperville', 'IL', 'United Health', '2022-11-14');
INSERT INTO Patients VALUES (51, 'Lisa', 'Clark', '1979-09-05', 'F', 'Rockford', 'IL', 'Cigna', '2023-11-24');
INSERT INTO Patients VALUES (52, 'David', 'Green', '1944-05-13', 'M', 'Waukegan', 'IL', 'Blue Cross Blue Shield', '2022-05-07');
INSERT INTO Patients VALUES (53, 'Donna', 'Perez', '1957-08-15', 'F', 'Rockford', 'IL', 'Medicare', '2023-12-06');
INSERT INTO Patients VALUES (54, 'Robert', 'Martin', '1951-11-21', 'M', 'Cicero', 'IL', 'United Health', '2020-04-22');
INSERT INTO Patients VALUES (55, 'Karen', 'Taylor', '1991-03-01', 'F', 'Chicago', 'IL', 'Aetna', '2023-10-28');
INSERT INTO Patients VALUES (56, 'Robert', 'Walker', '1963-11-19', 'M', 'Rockford', 'IL', 'Cigna', '2023-07-08');
INSERT INTO Patients VALUES (57, 'Barbara', 'Smith', '2003-07-08', 'F', 'Aurora', 'IL', 'Medicare', '2023-01-18');
INSERT INTO Patients VALUES (58, 'Joseph', 'Davis', '1958-03-26', 'M', 'Peoria', 'IL', 'Medicare', '2022-08-20');
INSERT INTO Patients VALUES (59, 'Dorothy', 'Lewis', '1946-08-06', 'F', 'Peoria', 'IL', 'Medicare', '2022-04-27');
INSERT INTO Patients VALUES (60, 'Thomas', 'Wright', '1954-11-08', 'M', 'Elgin', 'IL', 'Cigna', '2020-12-10');
INSERT INTO Patients VALUES (61, 'Jessica', 'Jackson', '1974-06-18', 'F', 'Naperville', 'IL', 'Blue Cross Blue Shield', '2021-04-13');
INSERT INTO Patients VALUES (62, 'William', 'Anderson', '2008-07-14', 'M', 'Joliet', 'IL', 'Medicaid', '2023-07-02');
INSERT INTO Patients VALUES (63, 'Susan', 'Ramirez', '1967-10-23', 'F', 'Chicago', 'IL', 'Medicaid', '2023-08-01');
INSERT INTO Patients VALUES (64, 'Daniel', 'Lee', '1967-07-18', 'M', 'Waukegan', 'IL', 'Self-Pay', '2021-08-08');
INSERT INTO Patients VALUES (65, 'Sarah', 'Lewis', '1954-01-13', 'F', 'Joliet', 'IL', 'Cigna', '2021-08-05');
INSERT INTO Patients VALUES (66, 'Kenneth', 'Scott', '2013-07-19', 'M', 'Cicero', 'IL', 'Blue Cross Blue Shield', '2020-11-14');
INSERT INTO Patients VALUES (67, 'Barbara', 'Walker', '1993-01-09', 'F', 'Springfield', 'IL', 'United Health', '2021-08-11');
INSERT INTO Patients VALUES (68, 'Christopher', 'Sanchez', '1981-07-09', 'M', 'Naperville', 'IL', 'Medicare', '2020-12-18');
INSERT INTO Patients VALUES (69, 'Patricia', 'White', '1988-11-03', 'F', 'Chicago', 'IL', 'Blue Cross Blue Shield', '2021-04-27');
INSERT INTO Patients VALUES (70, 'James', 'Green', '1997-04-05', 'M', 'Peoria', 'IL', 'Blue Cross Blue Shield', '2021-08-23');
INSERT INTO Patients VALUES (71, 'Sarah', 'Harris', '1995-10-20', 'F', 'Naperville', 'IL', 'Aetna', '2022-02-19');
INSERT INTO Patients VALUES (72, 'James', 'Lee', '1943-11-13', 'M', 'Springfield', 'IL', 'Aetna', '2020-10-23');
INSERT INTO Patients VALUES (73, 'Karen', 'Flores', '2001-10-26', 'F', 'Chicago', 'IL', 'United Health', '2023-11-12');
INSERT INTO Patients VALUES (74, 'Robert', 'King', '1973-01-28', 'M', 'Springfield', 'IL', 'Medicare', '2020-07-12');
INSERT INTO Patients VALUES (75, 'Sandra', 'Martinez', '1961-03-24', 'F', 'Waukegan', 'IL', 'United Health', '2023-08-14');
INSERT INTO Patients VALUES (76, 'Andrew', 'Jackson', '1975-04-27', 'M', 'Naperville', 'IL', 'United Health', '2023-04-25');
INSERT INTO Patients VALUES (77, 'Sandra', 'Nguyen', '1968-06-01', 'F', 'Peoria', 'IL', 'United Health', '2021-08-07');
INSERT INTO Patients VALUES (78, 'Daniel', 'Moore', '1973-05-20', 'M', 'Elgin', 'IL', 'Medicaid', '2020-09-07');
INSERT INTO Patients VALUES (79, 'Jennifer', 'Thomas', '1964-08-18', 'F', 'Rockford', 'IL', 'Medicare', '2023-08-26');
INSERT INTO Patients VALUES (80, 'James', 'Garcia', '1979-04-13', 'M', 'Rockford', 'IL', 'United Health', '2022-08-18');

-- ── INSERT: Appointments (~270 appointments, 2023–2024) ────────
INSERT INTO Appointments VALUES (1, 71, 1, '2023-08-09', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (2, 76, 1, '2024-07-10', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (3, 47, 1, '2023-01-18', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (4, 61, 1, '2024-05-02', 'Consultation', 'Scheduled');
INSERT INTO Appointments VALUES (5, 9, 1, '2023-01-21', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (6, 67, 1, '2023-11-10', 'Procedure', 'Scheduled');
INSERT INTO Appointments VALUES (7, 80, 1, '2023-12-04', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (8, 5, 1, '2023-08-23', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (9, 20, 1, '2024-10-03', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (10, 65, 1, '2024-06-20', 'Routine Checkup', 'Cancelled');
INSERT INTO Appointments VALUES (11, 78, 1, '2023-01-22', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (12, 36, 1, '2023-07-21', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (13, 53, 1, '2023-08-28', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (14, 52, 1, '2024-10-01', 'Procedure', 'Scheduled');
INSERT INTO Appointments VALUES (15, 7, 1, '2024-07-15', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (16, 40, 1, '2024-07-03', 'Follow-Up', 'Scheduled');
INSERT INTO Appointments VALUES (17, 60, 1, '2024-08-05', 'Emergency', 'Cancelled');
INSERT INTO Appointments VALUES (18, 35, 1, '2023-06-16', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (19, 44, 1, '2024-07-27', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (20, 70, 1, '2023-12-28', 'Follow-Up', 'Scheduled');
INSERT INTO Appointments VALUES (21, 50, 1, '2023-09-02', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (22, 49, 1, '2023-08-27', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (23, 19, 1, '2023-08-05', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (24, 63, 1, '2024-01-03', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (25, 39, 1, '2024-01-26', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (26, 80, 1, '2024-07-19', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (27, 45, 2, '2024-05-14', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (28, 3, 2, '2024-08-09', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (29, 46, 2, '2023-03-09', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (30, 54, 2, '2023-02-18', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (31, 60, 2, '2024-02-08', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (32, 47, 2, '2023-06-09', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (33, 80, 2, '2024-07-20', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (34, 13, 2, '2023-07-13', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (35, 53, 2, '2024-04-23', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (36, 16, 2, '2024-10-03', 'Follow-Up', 'Scheduled');
INSERT INTO Appointments VALUES (37, 3, 2, '2023-05-05', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (38, 27, 2, '2024-07-26', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (39, 19, 2, '2024-09-16', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (40, 14, 2, '2024-03-20', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (41, 67, 2, '2023-08-01', 'Routine Checkup', 'Scheduled');
INSERT INTO Appointments VALUES (42, 55, 2, '2024-07-15', 'Routine Checkup', 'Cancelled');
INSERT INTO Appointments VALUES (43, 19, 2, '2023-04-21', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (44, 71, 2, '2024-03-15', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (45, 9, 3, '2023-01-14', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (46, 17, 3, '2024-07-18', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (47, 46, 3, '2023-07-05', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (48, 80, 3, '2024-08-01', 'Procedure', 'Cancelled');
INSERT INTO Appointments VALUES (49, 35, 3, '2023-04-25', 'Consultation', 'Cancelled');
INSERT INTO Appointments VALUES (50, 24, 3, '2024-07-13', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (51, 73, 3, '2024-03-06', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (52, 15, 3, '2023-08-16', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (53, 42, 3, '2023-07-14', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (54, 59, 3, '2024-10-19', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (55, 54, 3, '2023-06-11', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (56, 47, 3, '2023-10-08', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (57, 45, 3, '2024-05-24', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (58, 73, 3, '2024-06-19', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (59, 40, 3, '2024-01-12', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (60, 45, 3, '2023-06-05', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (61, 68, 3, '2024-02-12', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (62, 78, 4, '2024-05-19', 'Follow-Up', 'Cancelled');
INSERT INTO Appointments VALUES (63, 51, 4, '2023-08-03', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (64, 66, 4, '2023-06-06', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (65, 68, 4, '2023-05-25', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (66, 31, 4, '2024-07-25', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (67, 37, 4, '2024-07-14', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (68, 18, 4, '2024-01-16', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (69, 19, 4, '2023-11-27', 'Emergency', 'Cancelled');
INSERT INTO Appointments VALUES (70, 54, 4, '2023-07-08', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (71, 4, 4, '2023-01-23', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (72, 61, 4, '2024-06-27', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (73, 79, 4, '2023-01-09', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (74, 78, 4, '2024-01-10', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (75, 74, 4, '2023-02-14', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (76, 65, 4, '2024-06-16', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (77, 43, 4, '2023-05-11', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (78, 62, 4, '2024-10-03', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (79, 25, 4, '2023-10-02', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (80, 67, 4, '2023-01-14', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (81, 22, 4, '2024-05-02', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (82, 21, 4, '2024-02-20', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (83, 48, 4, '2023-01-05', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (84, 61, 4, '2024-03-20', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (85, 41, 4, '2024-08-18', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (86, 18, 4, '2023-07-12', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (87, 53, 5, '2024-01-11', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (88, 8, 5, '2024-07-10', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (89, 36, 5, '2023-05-18', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (90, 4, 5, '2023-12-25', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (91, 32, 5, '2024-08-10', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (92, 45, 5, '2024-02-12', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (93, 21, 5, '2024-06-07', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (94, 46, 5, '2023-04-20', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (95, 45, 5, '2023-04-13', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (96, 72, 5, '2024-09-07', 'Procedure', 'Scheduled');
INSERT INTO Appointments VALUES (97, 6, 5, '2023-08-26', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (98, 44, 5, '2024-07-16', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (99, 33, 5, '2023-08-25', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (100, 74, 5, '2024-01-01', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (101, 45, 5, '2024-08-17', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (102, 79, 5, '2024-05-18', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (103, 37, 6, '2023-08-13', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (104, 19, 6, '2023-04-23', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (105, 45, 6, '2023-08-17', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (106, 61, 6, '2024-03-10', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (107, 5, 6, '2024-06-16', 'Follow-Up', 'Cancelled');
INSERT INTO Appointments VALUES (108, 38, 6, '2024-01-19', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (109, 15, 6, '2023-08-21', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (110, 55, 6, '2024-01-22', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (111, 2, 6, '2023-05-08', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (112, 61, 6, '2023-03-05', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (113, 32, 6, '2024-07-26', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (114, 7, 6, '2024-06-22', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (115, 40, 6, '2024-06-27', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (116, 6, 6, '2023-08-18', 'Routine Checkup', 'Cancelled');
INSERT INTO Appointments VALUES (117, 33, 6, '2023-06-25', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (118, 54, 6, '2023-11-15', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (119, 45, 6, '2024-09-10', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (120, 69, 6, '2023-03-15', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (121, 9, 7, '2023-01-20', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (122, 74, 7, '2023-07-22', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (123, 55, 7, '2024-01-12', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (124, 54, 7, '2023-05-06', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (125, 18, 7, '2023-04-11', 'Routine Checkup', 'Cancelled');
INSERT INTO Appointments VALUES (126, 12, 7, '2024-10-02', 'Consultation', 'Scheduled');
INSERT INTO Appointments VALUES (127, 6, 7, '2024-03-25', 'Procedure', 'No-Show');
INSERT INTO Appointments VALUES (128, 62, 7, '2023-11-10', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (129, 31, 7, '2024-09-13', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (130, 34, 7, '2023-11-15', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (131, 41, 7, '2024-06-14', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (132, 49, 7, '2024-04-18', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (133, 24, 7, '2024-07-21', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (134, 27, 7, '2023-07-12', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (135, 36, 7, '2024-04-17', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (136, 14, 7, '2024-07-08', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (137, 39, 7, '2024-10-21', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (138, 73, 7, '2024-09-02', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (139, 41, 8, '2023-03-05', 'Emergency', 'Cancelled');
INSERT INTO Appointments VALUES (140, 73, 8, '2023-10-13', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (141, 10, 8, '2023-09-20', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (142, 35, 8, '2024-06-08', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (143, 61, 8, '2023-08-21', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (144, 14, 8, '2023-12-15', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (145, 12, 8, '2023-06-18', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (146, 11, 8, '2024-07-08', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (147, 10, 8, '2023-12-24', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (148, 43, 8, '2023-10-21', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (149, 74, 8, '2024-05-09', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (150, 57, 8, '2024-10-03', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (151, 31, 9, '2023-02-14', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (152, 47, 9, '2024-10-20', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (153, 43, 9, '2024-06-01', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (154, 65, 9, '2023-12-16', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (155, 45, 9, '2024-06-23', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (156, 32, 9, '2024-07-11', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (157, 58, 9, '2024-06-23', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (158, 34, 9, '2024-07-21', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (159, 76, 9, '2023-02-04', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (160, 23, 9, '2024-07-05', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (161, 63, 9, '2023-10-16', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (162, 64, 9, '2024-01-04', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (163, 47, 9, '2024-09-25', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (164, 45, 10, '2023-12-15', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (165, 79, 10, '2024-02-05', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (166, 73, 10, '2023-04-18', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (167, 53, 10, '2024-03-23', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (168, 58, 10, '2023-09-25', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (169, 12, 10, '2024-06-22', 'Consultation', 'Cancelled');
INSERT INTO Appointments VALUES (170, 51, 10, '2023-06-07', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (171, 33, 10, '2023-12-06', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (172, 12, 10, '2024-04-12', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (173, 45, 10, '2024-06-01', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (174, 55, 10, '2024-06-08', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (175, 3, 10, '2024-02-12', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (176, 50, 10, '2023-06-26', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (177, 39, 10, '2023-07-07', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (178, 2, 10, '2024-03-13', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (179, 45, 10, '2023-01-26', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (180, 40, 10, '2023-11-26', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (181, 8, 10, '2023-11-04', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (182, 45, 10, '2024-09-24', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (183, 9, 10, '2023-12-21', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (184, 3, 10, '2023-10-08', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (185, 54, 11, '2024-05-27', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (186, 37, 11, '2024-05-03', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (187, 26, 11, '2024-07-26', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (188, 40, 11, '2023-07-08', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (189, 11, 11, '2024-07-21', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (190, 42, 11, '2023-04-03', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (191, 58, 11, '2023-04-04', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (192, 46, 11, '2023-01-10', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (193, 52, 11, '2024-07-18', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (194, 11, 11, '2024-04-27', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (195, 22, 11, '2024-06-24', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (196, 32, 11, '2024-07-18', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (197, 19, 11, '2024-05-18', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (198, 61, 12, '2024-09-08', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (199, 46, 12, '2024-03-06', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (200, 64, 12, '2024-02-02', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (201, 23, 12, '2024-10-11', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (202, 76, 12, '2023-05-05', 'Follow-Up', 'No-Show');
INSERT INTO Appointments VALUES (203, 63, 12, '2024-02-18', 'Procedure', 'No-Show');
INSERT INTO Appointments VALUES (204, 76, 12, '2024-06-24', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (205, 79, 12, '2023-07-16', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (206, 58, 12, '2023-03-23', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (207, 70, 12, '2023-10-26', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (208, 27, 12, '2024-02-03', 'Procedure', 'Scheduled');
INSERT INTO Appointments VALUES (209, 44, 12, '2024-07-16', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (210, 70, 13, '2023-04-08', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (211, 26, 13, '2023-03-21', 'Consultation', 'Scheduled');
INSERT INTO Appointments VALUES (212, 15, 13, '2023-06-16', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (213, 35, 13, '2024-02-23', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (214, 61, 13, '2024-03-10', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (215, 23, 13, '2024-02-07', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (216, 9, 13, '2023-07-18', 'Consultation', 'Cancelled');
INSERT INTO Appointments VALUES (217, 2, 13, '2024-08-17', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (218, 61, 13, '2024-07-09', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (219, 43, 13, '2024-01-16', 'Consultation', 'Cancelled');
INSERT INTO Appointments VALUES (220, 61, 13, '2023-10-28', 'Routine Checkup', 'Scheduled');
INSERT INTO Appointments VALUES (221, 39, 13, '2024-06-27', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (222, 8, 13, '2024-02-10', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (223, 3, 13, '2024-08-09', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (224, 16, 13, '2024-04-16', 'Procedure', 'Completed');
INSERT INTO Appointments VALUES (225, 3, 13, '2023-02-19', 'Follow-Up', 'Cancelled');
INSERT INTO Appointments VALUES (226, 27, 13, '2023-06-01', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (227, 49, 14, '2024-06-07', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (228, 39, 14, '2024-06-11', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (229, 77, 14, '2023-05-05', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (230, 29, 14, '2024-08-16', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (231, 24, 14, '2024-02-08', 'Consultation', 'Completed');
INSERT INTO Appointments VALUES (232, 12, 14, '2024-03-04', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (233, 24, 14, '2024-06-21', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (234, 17, 14, '2024-08-13', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (235, 5, 14, '2024-08-01', 'Consultation', 'No-Show');
INSERT INTO Appointments VALUES (236, 3, 14, '2024-08-08', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (237, 67, 14, '2024-05-22', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (238, 17, 14, '2023-01-17', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (239, 12, 14, '2024-01-23', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (240, 67, 14, '2023-07-05', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (241, 12, 14, '2023-09-16', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (242, 62, 14, '2023-01-22', 'Routine Checkup', 'Cancelled');
INSERT INTO Appointments VALUES (243, 64, 14, '2023-01-17', 'Routine Checkup', 'No-Show');
INSERT INTO Appointments VALUES (244, 30, 15, '2024-05-15', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (245, 6, 15, '2023-02-21', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (246, 59, 15, '2023-06-28', 'Emergency', 'No-Show');
INSERT INTO Appointments VALUES (247, 22, 15, '2023-08-02', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (248, 17, 15, '2024-06-14', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (249, 44, 15, '2024-08-20', 'Routine Checkup', 'Completed');
INSERT INTO Appointments VALUES (250, 21, 15, '2024-06-16', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (251, 59, 15, '2023-07-03', 'Emergency', 'Completed');
INSERT INTO Appointments VALUES (252, 61, 15, '2024-07-21', 'Emergency', 'Scheduled');
INSERT INTO Appointments VALUES (253, 7, 15, '2024-10-11', 'Procedure', 'No-Show');
INSERT INTO Appointments VALUES (254, 47, 15, '2024-01-25', 'Follow-Up', 'Completed');
INSERT INTO Appointments VALUES (255, 53, 15, '2023-07-07', 'Routine Checkup', 'Cancelled');

-- ── INSERT: Billing (records for all Completed appointments) ───
INSERT INTO Billing VALUES (1, 1, 90.08, 77.17, 57.86, '2023-08-07', 'Insurance');
INSERT INTO Billing VALUES (2, 3, 196.79, 111.09, 154.09, '2023-02-04', 'Credit Card');
INSERT INTO Billing VALUES (3, 5, 176.39, 175.07, 142.67, '2023-02-20', 'Insurance');
INSERT INTO Billing VALUES (4, 7, 108.08, 80.13, 66.78, '2024-01-15', 'Insurance');
INSERT INTO Billing VALUES (5, 8, 104.18, 100.04, 77.06, '2023-08-14', 'Insurance');
INSERT INTO Billing VALUES (6, 9, 113.45, 100.22, 86.76, '2024-12-10', 'Insurance');
INSERT INTO Billing VALUES (7, 11, 77.59, 77.59, 63.21, '2023-01-16', 'Insurance');
INSERT INTO Billing VALUES (8, 13, 161.71, 149.7, 120.19, '2023-09-03', 'Insurance');
INSERT INTO Billing VALUES (9, 15, 143.65, 132.49, 115.51, '2024-09-20', 'Insurance');
INSERT INTO Billing VALUES (10, 18, 93.08, 70.96, 59.75, '2023-06-09', 'Insurance');
INSERT INTO Billing VALUES (11, 19, 112.32, 95.64, 81.9, '2024-09-16', 'Insurance');
INSERT INTO Billing VALUES (12, 22, 79.63, 79.63, 61.74, '2023-09-04', 'Insurance');
INSERT INTO Billing VALUES (13, 23, 196.15, 176.98, 132.3, '2023-10-28', 'Insurance');
INSERT INTO Billing VALUES (14, 24, 190.12, 183.35, 161.53, '2024-03-23', 'Credit Card');
INSERT INTO Billing VALUES (15, 25, 121.86, 103.69, 77.02, '2024-01-06', 'Insurance');
INSERT INTO Billing VALUES (16, 26, 154.74, 134.76, 108.49, '2024-08-22', 'Insurance');
INSERT INTO Billing VALUES (17, 27, 112.77, 27.95, 92.46, '2024-06-19', 'Insurance');
INSERT INTO Billing VALUES (18, 28, 160.72, 150.81, 122.76, '2024-09-25', 'Insurance');
INSERT INTO Billing VALUES (19, 29, 187.93, 174.61, 139.48, '2023-05-05', 'Insurance');
INSERT INTO Billing VALUES (20, 30, 189.19, 180.67, 148.08, '2023-03-24', 'Credit Card');
INSERT INTO Billing VALUES (21, 32, 121.07, 121.07, 98.35, '2023-07-04', 'Insurance');
INSERT INTO Billing VALUES (22, 33, 154.43, 126.58, 108.43, '2024-07-02', 'Insurance');
INSERT INTO Billing VALUES (23, 34, 193.67, 193.67, 155.8, '2023-08-21', 'Insurance');
INSERT INTO Billing VALUES (24, 35, 130.59, 116.29, 96.04, '2024-06-12', 'Insurance');
INSERT INTO Billing VALUES (25, 37, 178.73, 153.15, 129.03, '2023-05-26', 'Cash');
INSERT INTO Billing VALUES (26, 38, 183.31, 149.82, 115.3, '2024-07-06', 'Insurance');
INSERT INTO Billing VALUES (27, 43, 115.65, 115.65, 94.7, '2023-04-26', 'Insurance');
INSERT INTO Billing VALUES (28, 44, 178.43, 148.92, 122.71, '2024-04-12', 'Check');
INSERT INTO Billing VALUES (29, 46, 90.28, 81.97, 61.19, '2024-09-02', 'Check');
INSERT INTO Billing VALUES (30, 47, 88.53, 86.06, 69.58, '2023-08-28', 'Insurance');
INSERT INTO Billing VALUES (31, 50, 154.15, 118.65, 93.53, '2024-08-06', 'Insurance');
INSERT INTO Billing VALUES (32, 51, 85.2, 73.24, 59.43, '2024-03-25', 'Insurance');
INSERT INTO Billing VALUES (33, 52, 80.68, 15.81, 61.26, '2023-08-25', 'Insurance');
INSERT INTO Billing VALUES (34, 53, 141.57, 113.79, 92.11, '2023-08-28', 'Insurance');
INSERT INTO Billing VALUES (35, 56, 140.5, 127.76, 106.69, '2023-10-03', 'Insurance');
INSERT INTO Billing VALUES (36, 57, 93.31, 78.55, 60.04, '2024-05-25', 'Insurance');
INSERT INTO Billing VALUES (37, 58, 196.37, 169.71, 131.48, '2024-07-19', 'Insurance');
INSERT INTO Billing VALUES (38, 59, 183.03, 175.27, 144.26, '2024-03-26', 'Insurance');
INSERT INTO Billing VALUES (39, 60, 176.37, 74.07, 138.31, '2023-06-08', 'Insurance');
INSERT INTO Billing VALUES (40, 61, 171.81, 163.57, 137.76, '2024-03-04', 'Insurance');
INSERT INTO Billing VALUES (41, 63, 646.79, 591.38, 434.81, '2023-10-17', 'Insurance');
INSERT INTO Billing VALUES (42, 64, 716.71, 137.8, 460.3, '2023-06-17', 'Insurance');
INSERT INTO Billing VALUES (43, 65, 494.73, 467.86, 358.35, '2023-05-24', 'Insurance');
INSERT INTO Billing VALUES (44, 66, 416.33, 391.99, 338.24, '2024-09-19', 'Payment Plan');
INSERT INTO Billing VALUES (45, 68, 338.48, 338.48, 266.08, '2024-02-15', 'Cash');
INSERT INTO Billing VALUES (46, 74, 307.22, 270.23, 234.4, '2024-02-20', 'Insurance');
INSERT INTO Billing VALUES (47, 75, 417.12, 264.26, 318.05, '2023-02-17', 'Insurance');
INSERT INTO Billing VALUES (48, 76, 839.19, 677.66, 550.34, '2024-08-22', 'Insurance');
INSERT INTO Billing VALUES (49, 78, 394.91, 381.16, 323.3, '2024-11-27', 'Insurance');
INSERT INTO Billing VALUES (50, 79, 735.63, 691.2, 512.09, '2023-11-06', 'Insurance');
INSERT INTO Billing VALUES (51, 80, 847.21, 180.58, 541.96, '2023-02-10', 'Insurance');
INSERT INTO Billing VALUES (52, 81, 527.92, 230.32, 391.02, '2024-06-12', 'Insurance');
INSERT INTO Billing VALUES (53, 82, 318.32, 304.43, 245.51, '2024-04-05', 'Insurance');
INSERT INTO Billing VALUES (54, 83, 459.2, 55.53, 303.67, '2023-03-13', 'Cash');
INSERT INTO Billing VALUES (55, 84, 849.22, 95.31, 546.93, '2024-05-15', 'Payment Plan');
INSERT INTO Billing VALUES (56, 85, 450.98, 343.08, 286.21, '2024-09-17', 'Insurance');
INSERT INTO Billing VALUES (57, 86, 546.42, 506.05, 446.02, '2023-08-23', 'Insurance');
INSERT INTO Billing VALUES (58, 87, 667.66, 632.7, 501.86, '2024-01-25', 'Check');
INSERT INTO Billing VALUES (59, 88, 812.8, 643.91, 528.0, '2024-07-09', 'Insurance');
INSERT INTO Billing VALUES (60, 89, 376.12, 376.12, 303.59, '2023-07-11', 'Credit Card');
INSERT INTO Billing VALUES (61, 90, 400.16, 231.23, 290.46, '2024-02-10', 'Insurance');
INSERT INTO Billing VALUES (62, 91, 314.15, 300.62, 240.62, '2024-09-28', 'Insurance');
INSERT INTO Billing VALUES (63, 92, 461.9, 377.44, 324.54, '2024-03-13', 'Credit Card');
INSERT INTO Billing VALUES (64, 93, 573.39, 352.29, 406.95, '2024-08-15', 'Check');
INSERT INTO Billing VALUES (65, 94, 284.66, 221.61, 177.53, '2023-05-12', 'Insurance');
INSERT INTO Billing VALUES (66, 95, 593.42, 534.59, 463.8, '2023-04-13', 'Insurance');
INSERT INTO Billing VALUES (67, 97, 364.9, 344.56, 290.64, '2023-09-20', 'Insurance');
INSERT INTO Billing VALUES (68, 98, 744.98, 647.08, 507.36, '2024-09-28', 'Insurance');
INSERT INTO Billing VALUES (69, 99, 691.2, 636.82, 503.45, '2023-09-05', 'Credit Card');
INSERT INTO Billing VALUES (70, 100, 366.32, 366.32, 294.37, '2024-03-24', 'Insurance');
INSERT INTO Billing VALUES (71, 101, 378.71, 378.71, 303.22, '2024-10-22', 'Insurance');
INSERT INTO Billing VALUES (72, 102, 834.56, 793.16, 621.45, '2024-06-16', 'Insurance');
INSERT INTO Billing VALUES (73, 104, 532.15, 445.52, 349.31, '2023-06-23', 'Insurance');
INSERT INTO Billing VALUES (74, 105, 309.92, 155.27, 214.13, '2023-08-18', 'Payment Plan');
INSERT INTO Billing VALUES (75, 106, 313.72, 307.42, 241.29, '2024-03-06', 'Insurance');
INSERT INTO Billing VALUES (76, 108, 840.31, 770.38, 624.09, '2024-01-28', 'Insurance');
INSERT INTO Billing VALUES (77, 109, 288.03, 253.34, 216.19, '2023-10-28', 'Insurance');
INSERT INTO Billing VALUES (78, 110, 360.15, 290.47, 241.73, '2024-02-11', 'Insurance');
INSERT INTO Billing VALUES (79, 111, 545.28, 130.03, 0.0, '2023-07-25', 'Insurance');
INSERT INTO Billing VALUES (80, 112, 706.21, 638.34, 517.84, '2023-05-26', 'Insurance');
INSERT INTO Billing VALUES (81, 113, 581.06, 313.02, 438.27, '2024-09-07', 'Insurance');
INSERT INTO Billing VALUES (82, 114, 558.63, 47.91, 445.65, '2024-07-15', 'Insurance');
INSERT INTO Billing VALUES (83, 118, 669.16, 600.74, 498.92, '2023-11-18', 'Insurance');
INSERT INTO Billing VALUES (84, 120, 387.43, 166.26, 307.06, '2023-05-25', 'Check');
INSERT INTO Billing VALUES (85, 121, 229.46, 209.5, 159.84, '2023-01-17', 'Payment Plan');
INSERT INTO Billing VALUES (86, 122, 595.55, 589.08, 504.94, '2023-09-19', 'Credit Card');
INSERT INTO Billing VALUES (87, 124, 583.71, 527.31, 388.85, '2023-07-14', 'Check');
INSERT INTO Billing VALUES (88, 128, 293.61, 293.61, 238.18, '2024-01-20', 'Insurance');
INSERT INTO Billing VALUES (89, 131, 307.36, 251.72, 194.28, '2024-07-10', 'Insurance');
INSERT INTO Billing VALUES (90, 132, 571.5, 554.47, 482.9, '2024-05-06', 'Insurance');
INSERT INTO Billing VALUES (91, 133, 579.19, 2.4, 356.99, '2024-07-27', 'Insurance');
INSERT INTO Billing VALUES (92, 134, 503.37, 421.14, 370.3, '2023-09-14', 'Insurance');
INSERT INTO Billing VALUES (93, 136, 321.06, 200.19, 217.67, '2024-08-19', 'Insurance');
INSERT INTO Billing VALUES (94, 137, 376.88, 41.98, 271.95, '2024-11-28', 'Insurance');
INSERT INTO Billing VALUES (95, 138, 591.97, 28.61, 470.77, '2024-10-18', 'Insurance');
INSERT INTO Billing VALUES (96, 140, 542.47, 437.18, 342.18, '2023-11-02', 'Insurance');
INSERT INTO Billing VALUES (97, 142, 375.19, 321.43, 240.45, '2024-07-26', 'Insurance');
INSERT INTO Billing VALUES (98, 145, 221.56, 183.13, 150.19, '2023-07-01', 'Insurance');
INSERT INTO Billing VALUES (99, 146, 511.54, 388.35, 326.0, '2024-07-14', 'Insurance');
INSERT INTO Billing VALUES (100, 147, 296.04, 228.95, 184.59, '2024-02-13', 'Credit Card');
INSERT INTO Billing VALUES (101, 148, 351.09, 351.09, 283.82, '2023-11-10', 'Insurance');
INSERT INTO Billing VALUES (102, 149, 620.11, 309.4, 452.66, '2024-05-24', 'Insurance');
INSERT INTO Billing VALUES (103, 151, 645.91, 609.41, 455.65, '2023-04-14', 'Insurance');
INSERT INTO Billing VALUES (104, 152, 319.22, 314.17, 255.28, '2024-12-22', 'Insurance');
INSERT INTO Billing VALUES (105, 153, 434.7, 382.97, 310.43, '2024-07-15', 'Insurance');
INSERT INTO Billing VALUES (106, 154, 615.04, 474.28, 380.64, '2024-01-15', 'Insurance');
INSERT INTO Billing VALUES (107, 155, 342.12, 333.71, 266.25, '2024-08-26', 'Insurance');
INSERT INTO Billing VALUES (108, 156, 413.3, 413.3, 338.77, '2024-08-01', 'Insurance');
INSERT INTO Billing VALUES (109, 157, 541.02, 306.64, 444.34, '2024-06-12', 'Insurance');
INSERT INTO Billing VALUES (110, 158, 478.98, 441.49, 349.24, '2024-09-23', 'Credit Card');
INSERT INTO Billing VALUES (111, 159, 290.54, 253.71, 218.65, '2023-03-14', 'Insurance');
INSERT INTO Billing VALUES (112, 160, 408.44, 36.25, 289.19, '2024-08-18', 'Insurance');
INSERT INTO Billing VALUES (113, 161, 223.58, 222.42, 182.03, '2023-10-25', 'Insurance');
INSERT INTO Billing VALUES (114, 164, 156.67, 130.38, 109.14, '2024-02-19', 'Insurance');
INSERT INTO Billing VALUES (115, 166, 145.41, 132.54, 96.5, '2023-06-27', 'Insurance');
INSERT INTO Billing VALUES (116, 167, 146.14, 145.8, 120.46, '2024-05-21', 'Insurance');
INSERT INTO Billing VALUES (117, 168, 149.98, 146.59, 120.61, '2023-11-01', 'Credit Card');
INSERT INTO Billing VALUES (118, 170, 157.83, 133.7, 106.43, '2023-07-22', 'Insurance');
INSERT INTO Billing VALUES (119, 171, 174.18, 161.37, 120.9, '2024-01-06', 'Credit Card');
INSERT INTO Billing VALUES (120, 172, 137.56, 120.15, 104.51, '2024-04-01', 'Insurance');
INSERT INTO Billing VALUES (121, 174, 155.6, 121.38, 96.89, '2024-06-21', 'Payment Plan');
INSERT INTO Billing VALUES (122, 175, 90.14, 72.44, 62.25, '2024-02-05', 'Insurance');
INSERT INTO Billing VALUES (123, 176, 139.46, 111.2, 91.29, '2023-08-01', 'Credit Card');
INSERT INTO Billing VALUES (124, 177, 80.46, 73.58, 64.17, '2023-08-21', 'Insurance');
INSERT INTO Billing VALUES (125, 178, 129.64, 32.16, 0.0, '2024-03-01', 'Insurance');
INSERT INTO Billing VALUES (126, 179, 137.86, 113.4, 97.91, '2023-03-18', 'Insurance');
INSERT INTO Billing VALUES (127, 180, 114.07, 96.9, 84.36, '2024-01-14', 'Insurance');
INSERT INTO Billing VALUES (128, 181, 80.5, 0.66, 60.1, '2023-11-23', 'Insurance');
INSERT INTO Billing VALUES (129, 182, 87.69, 86.6, 67.68, '2024-09-11', 'Credit Card');
INSERT INTO Billing VALUES (130, 183, 126.08, 12.89, 77.19, '2023-12-19', 'Insurance');
INSERT INTO Billing VALUES (131, 184, 113.3, 92.45, 71.72, '2023-12-24', 'Insurance');
INSERT INTO Billing VALUES (132, 185, 86.94, 80.46, 65.04, '2024-05-13', 'Insurance');
INSERT INTO Billing VALUES (133, 186, 111.89, 89.57, 74.31, '2024-06-19', 'Payment Plan');
INSERT INTO Billing VALUES (134, 187, 168.24, 152.69, 118.37, '2024-07-11', 'Insurance');
INSERT INTO Billing VALUES (135, 188, 80.99, 48.5, 66.36, '2023-09-14', 'Insurance');
INSERT INTO Billing VALUES (136, 189, 131.78, 110.02, 91.68, '2024-08-26', 'Insurance');
INSERT INTO Billing VALUES (137, 190, 152.01, 117.21, 94.85, '2023-04-18', 'Insurance');
INSERT INTO Billing VALUES (138, 191, 143.61, 78.03, 118.33, '2023-05-05', 'Insurance');
INSERT INTO Billing VALUES (139, 193, 85.19, 43.24, 65.99, '2024-07-05', 'Insurance');
INSERT INTO Billing VALUES (140, 194, 81.45, 47.92, 65.04, '2024-05-04', 'Insurance');
INSERT INTO Billing VALUES (141, 195, 113.27, 94.59, 78.59, '2024-07-05', 'Insurance');
INSERT INTO Billing VALUES (142, 196, 102.98, 92.63, 74.21, '2024-09-26', 'Insurance');
INSERT INTO Billing VALUES (143, 197, 131.57, 51.07, 88.25, '2024-05-26', 'Insurance');
INSERT INTO Billing VALUES (144, 198, 140.69, 107.91, 92.66, '2024-09-19', 'Credit Card');
INSERT INTO Billing VALUES (145, 199, 155.62, 70.86, 117.26, '2024-05-19', 'Insurance');
INSERT INTO Billing VALUES (146, 200, 135.17, 20.24, 0.0, '2024-04-07', 'Credit Card');
INSERT INTO Billing VALUES (147, 201, 133.66, 133.66, 111.95, '2024-10-12', 'Insurance');
INSERT INTO Billing VALUES (148, 204, 147.88, 147.88, 119.6, '2024-08-02', 'Insurance');
INSERT INTO Billing VALUES (149, 205, 82.78, 82.49, 62.25, '2023-09-22', 'Insurance');
INSERT INTO Billing VALUES (150, 206, 153.7, 149.25, 124.2, '2023-03-14', 'Insurance');
INSERT INTO Billing VALUES (151, 207, 143.72, 112.1, 91.37, '2023-11-09', 'Check');
INSERT INTO Billing VALUES (152, 209, 140.36, 30.21, 102.97, '2024-07-14', 'Insurance');
INSERT INTO Billing VALUES (153, 210, 264.38, 250.88, 207.48, '2023-05-27', 'Insurance');
INSERT INTO Billing VALUES (154, 212, 256.91, 229.83, 186.96, '2023-07-15', 'Insurance');
INSERT INTO Billing VALUES (155, 213, 202.82, 182.97, 145.85, '2024-03-27', 'Insurance');
INSERT INTO Billing VALUES (156, 214, 340.56, 270.19, 206.94, '2024-05-05', 'Insurance');
INSERT INTO Billing VALUES (157, 215, 224.31, 224.31, 190.27, '2024-04-09', 'Insurance');
INSERT INTO Billing VALUES (158, 217, 150.4, 36.81, 0.0, '2024-08-04', 'Insurance');
INSERT INTO Billing VALUES (159, 218, 264.45, 237.16, 186.19, '2024-09-23', 'Insurance');
INSERT INTO Billing VALUES (160, 221, 222.53, 214.88, 165.12, '2024-08-16', 'Insurance');
INSERT INTO Billing VALUES (161, 222, 320.74, 182.46, 229.44, '2024-02-27', 'Insurance');
INSERT INTO Billing VALUES (162, 224, 369.34, 368.17, 284.83, '2024-05-24', 'Credit Card');
INSERT INTO Billing VALUES (163, 226, 145.72, 120.85, 92.98, '2023-07-23', 'Check');
INSERT INTO Billing VALUES (164, 227, 250.57, 162.78, 198.84, '2024-07-18', 'Insurance');
INSERT INTO Billing VALUES (165, 228, 342.6, 274.85, 225.24, '2024-06-17', 'Insurance');
INSERT INTO Billing VALUES (166, 229, 379.32, 289.18, 249.24, '2023-07-19', 'Credit Card');
INSERT INTO Billing VALUES (167, 230, 338.26, 318.22, 279.44, '2024-08-24', 'Insurance');
INSERT INTO Billing VALUES (168, 231, 345.29, 303.97, 239.11, '2024-03-28', 'Insurance');
INSERT INTO Billing VALUES (169, 232, 221.54, 208.91, 175.37, '2024-05-15', 'Insurance');
INSERT INTO Billing VALUES (170, 233, 125.66, 111.32, 87.89, '2024-06-16', 'Insurance');
INSERT INTO Billing VALUES (171, 236, 202.97, 152.92, 127.54, '2024-08-10', 'Check');
INSERT INTO Billing VALUES (172, 237, 353.37, 323.96, 239.95, '2024-06-01', 'Insurance');
INSERT INTO Billing VALUES (173, 238, 302.0, 298.97, 233.83, '2023-03-02', 'Insurance');
INSERT INTO Billing VALUES (174, 239, 212.67, 96.1, 153.21, '2024-03-01', 'Insurance');
INSERT INTO Billing VALUES (175, 241, 320.05, 302.26, 250.58, '2023-09-02', 'Insurance');
INSERT INTO Billing VALUES (176, 244, 157.17, 118.76, 95.67, '2024-07-04', 'Insurance');
INSERT INTO Billing VALUES (177, 245, 351.52, 339.57, 284.77, '2023-03-06', 'Insurance');
INSERT INTO Billing VALUES (178, 247, 356.03, 319.67, 251.42, '2023-09-20', 'Insurance');
INSERT INTO Billing VALUES (179, 248, 180.64, 159.73, 120.87, '2024-08-24', 'Insurance');
INSERT INTO Billing VALUES (180, 249, 306.2, 253.63, 216.18, '2024-10-20', 'Insurance');
INSERT INTO Billing VALUES (181, 250, 242.74, 35.14, 158.51, '2024-08-13', 'Insurance');
INSERT INTO Billing VALUES (182, 251, 142.05, 38.07, 110.03, '2023-09-18', 'Insurance');
INSERT INTO Billing VALUES (183, 254, 205.89, 195.83, 163.69, '2024-01-02', 'Cash');

-- End of setup script
-- Run SELECT COUNT(*) FROM Appointments; to verify load.