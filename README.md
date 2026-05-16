# Cedar Valley Medical Group — SQL Analysis

## Project Overview

Cedar Valley Medical Group recently onboarded a new Chief Operating Officer (COO) who discovered that the clinic had years of untapped operational data in a MySQL database. This project simulates a real consulting engagement: answer key business questions using SQL to give leadership a clear, data-driven picture of clinic performance.

**Tools:** MySQL  
**Skills Demonstrated:** Aggregation, GROUP BY / HAVING, JOINs (multi-table), Subqueries, Filtering with LIKE, Date functions (YEAR / MONTH), Aliases, ORDER BY + LIMIT

---

## Database Schema

The database (`cedar_valley_medical`) contains five related tables:

```
Departments   →   Doctors   →   Appointments   →   Billing
                                     ↑
                               Patients ──────────────┘
```

| Table | Key Columns |
|---|---|
| `Departments` | department_id, department_name, floor_number |
| `Doctors` | doctor_id, first/last name, specialty, department_id, hire_date, hourly_rate |
| `Patients` | patient_id, first/last name, DOB, gender, city, state, insurance_provider |
| `Appointments` | appointment_id, patient_id, doctor_id, appointment_date, type, status |
| `Billing` | billing_id, appointment_id, amount_charged, amount_paid, insurance_covered |

---

## Business Questions & Approach

### Q1 — Total Patient Count
**Question:** How many patients does Cedar Valley currently have registered?

**Approach:** Simple `COUNT()` on the `patients` table.

```sql
SELECT COUNT(patient_id) AS total_patients
FROM patients;
```

---

### Q2 — Patient Count by Insurance Provider
**Question:** Which insurance providers cover the most patients? Sorted most to least common.

**Approach:** `GROUP BY` insurance provider with `COUNT()`, sorted descending.

```sql
SELECT
    insurance_provider,
    COUNT(patient_id) AS total_patients
FROM patients
GROUP BY insurance_provider
ORDER BY total_patients DESC;
```

---

### Q3 — Appointment Volume by Month & Year
**Question:** Are there any seasonal trends in appointment volume across 2023–2024?

**Approach:** Used `YEAR()` and `MONTH()` date functions to extract period, then grouped and sorted to surface the top months.

```sql
SELECT
    YEAR(appointment_date)  AS appt_year,
    MONTH(appointment_date) AS appt_month,
    COUNT(*)                AS total_appointments
FROM appointments
GROUP BY appt_year, appt_month
ORDER BY total_appointments DESC;
```

---

### Q4 — High-Frequency Patients (More Than 3 Appointments)
**Question:** Which individual patients have had more than 3 appointments? Who has the most?

**Approach:** `JOIN` patients to appointments, `GROUP BY` patient, filter with `HAVING COUNT > 3`, and use `CONCAT()` for a readable full name.

```sql
SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS full_name,
    COUNT(a.appointment_id)                AS total_appointments
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name
HAVING COUNT(a.appointment_id) > 3
ORDER BY total_appointments DESC;
```

---

### Q5 — Total Count of High-Frequency Patients
**Question:** How many patients in total have had more than 3 appointments? (No patient details, just the number.)

**Approach:** Used a subquery inside `WHERE ... IN` to first identify qualifying patient IDs, then wrapped it in an outer `COUNT(*)`.

```sql
SELECT COUNT(*) AS patients_with_4_plus_appointments
FROM patients p
WHERE p.patient_id IN (
    SELECT patient_id
    FROM appointments
    GROUP BY patient_id
    HAVING COUNT(*) > 3
);
```

---

### Q6 — 3 Least Busy Doctors (by Completed Appointments)
**Question:** Which 3 doctors have the fewest completed appointments? What department are they in?

**Approach:** Two JOINs (doctors → appointments, doctors → departments), filtered on `status = 'Completed'`, grouped and sorted ascending, limited to 3 results.

```sql
SELECT
    CONCAT(dr.first_name, ' ', dr.last_name) AS doctor_name,
    dp.department_name,
    COUNT(a.appointment_id)                  AS total_completed
FROM doctors dr
JOIN appointments a   ON dr.doctor_id     = a.doctor_id
JOIN departments dp   ON dr.department_id = dp.department_id
WHERE a.status = 'Completed'
GROUP BY dr.doctor_id, doctor_name, dp.department_name
ORDER BY total_completed ASC
LIMIT 3;
```

---

### Q8 — 'Blue' Insurance Network — Patient Distribution by City
**Question:** How many patients have a 'Blue' insurance provider (e.g., Blue Cross Blue Shield), and where are they located?

**Approach:** `LIKE '%Blue%'` wildcard filter on `insurance_provider`, grouped by city to show geographic distribution.

```sql
SELECT
    city,
    COUNT(*) AS blue_patients
FROM patients
WHERE insurance_provider LIKE '%Blue%'
GROUP BY city
ORDER BY blue_patients DESC;
```

**Business Insight:** This distribution helps the COO identify which cities have the highest concentration of Blue-network patients — useful for evaluating whether a deeper partnership with Blue insurance networks would be geographically strategic.

---

## Key Takeaways

- Multi-table JOINs reveal operational stories that no single table can tell on its own
- `HAVING` is essential for filtering on aggregated values — `WHERE` won't work post-aggregation
- Subqueries provide a clean way to answer "how many meet this criteria?" without exposing individual records
- Wildcard filtering (`LIKE`) enables flexible, real-world searches on fields like insurance provider names
- Date functions (`YEAR()`, `MONTH()`) unlock time-series insights from raw date columns

---

## Files

| File | Description |
|---|---|
| `cedar_valley_medical_analysis.sql` | All queries, clearly labeled with comments |
| `aa630_midterm_cedar_valley_medical.sql` | Original database schema and seed data |

---

## How to Run

1. Clone this repository
2. Open MySQL Workbench (or any MySQL client)
3. Run `aa630_midterm_cedar_valley_medical.sql` to create and populate the database
4. Open and run `cedar_valley_medical_analysis.sql` to execute all analysis queries
