-- ============================================================
--  Cedar Valley Medical Group — Operational Data Analysis
--  Tools: MySQL
--  Author: [Your Name]
--  Description: Eight business questions answered for an
--               incoming COO seeking a first look at clinic
--               operations, patient demographics, appointment
--               trends, and insurance coverage.
-- ============================================================

USE cedar_valley_medical;

-- ──────────────────────────────────────────────────────────────
-- Q1: Total Patient Count
-- How many patients does Cedar Valley currently have registered?
-- ──────────────────────────────────────────────────────────────
SELECT COUNT(patient_id) AS total_patients
FROM patients;

-- ──────────────────────────────────────────────────────────────
-- Q2: Patient Count by Insurance Provider
-- Which provider is most common? Least common?
-- Output: insurance_provider, total_patients (sorted most → least)
-- ──────────────────────────────────────────────────────────────
SELECT
    insurance_provider,
    COUNT(patient_id) AS total_patients
FROM patients
GROUP BY insurance_provider
ORDER BY total_patients DESC;

-- ──────────────────────────────────────────────────────────────
-- Q3: Appointment Volume by Month and Year
-- Do any seasonal trends appear across 2023 and 2024?
-- Output: appt_year, appt_month, total_appointments (sorted highest → lowest)
-- ──────────────────────────────────────────────────────────────
SELECT
    YEAR(appointment_date)  AS appt_year,
    MONTH(appointment_date) AS appt_month,
    COUNT(*)                AS total_appointments
FROM appointments
GROUP BY appt_year, appt_month
ORDER BY total_appointments DESC;

-- ──────────────────────────────────────────────────────────────
-- Q4: High-Frequency Patients (More Than 3 Appointments)
-- Who are the patients with the most appointments?
-- Output: full_name, total_appointments (sorted most → least)
-- ──────────────────────────────────────────────────────────────
SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS full_name,
    COUNT(a.appointment_id)                AS total_appointments
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name
HAVING COUNT(a.appointment_id) > 3
ORDER BY total_appointments DESC;

-- ──────────────────────────────────────────────────────────────
-- Q5: Count of High-Frequency Patients
-- How many patients in total have had more than 3 appointments?
-- Output: single count (no patient details)
-- ──────────────────────────────────────────────────────────────
SELECT COUNT(*) AS patients_with_4_plus_appointments
FROM patients p
WHERE p.patient_id IN (
    SELECT patient_id
    FROM appointments
    GROUP BY patient_id
    HAVING COUNT(*) > 3
);

-- ──────────────────────────────────────────────────────────────
-- Q6: 3 Least Busy Doctors by Completed Appointments
-- Which doctors have the fewest completed appointments?
-- Output: doctor_name, department_name, total_completed (ascending)
-- ──────────────────────────────────────────────────────────────
SELECT
    CONCAT(dr.first_name, ' ', dr.last_name) AS doctor_name,
    dp.department_name,
    COUNT(a.appointment_id)                  AS total_completed
FROM doctors dr
JOIN appointments a   ON dr.doctor_id    = a.doctor_id
JOIN departments dp   ON dr.department_id = dp.department_id
WHERE a.status = 'Completed'
GROUP BY dr.doctor_id, doctor_name, dp.department_name
ORDER BY total_completed ASC
LIMIT 3;

-- ──────────────────────────────────────────────────────────────
-- Q8: Blue Insurance Network — Patient Distribution by City
-- Where are 'Blue' insurance patients located, and how many per city?
-- Output: city, blue_patients (sorted ascending)
-- ──────────────────────────────────────────────────────────────
SELECT
    city,
    COUNT(*) AS blue_patients
FROM patients
WHERE insurance_provider LIKE '%Blue%'
GROUP BY city
ORDER BY blue_patients DESC;
