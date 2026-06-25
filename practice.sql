--PART A

-- 1. Show all patients from the Cardiology department where age is greater than 50.
SELECT patient_name, department, age
FROM patients
WHERE department = "Cardiology" AND age > 50;
-- 8 Rows

--2. Show all patients who live in Cebu City OR Davao City.
SELECT patient_name, city
FROM patients
WHERE city = "Cebu City" OR "Davao City";
-- 10 rows

-- 3 Show all patients who are NOT in the Pediatrics department.
SELECT patient_name,department
FROM patients
WHERE department IS NOT "Pediatrics";
--42 rows

-- 4 Show all Female patients whose status is 'Critical'.
SELECT patient_name, gender, status
FROM patients
WHERE gender = "Female" AND status = "Critical"
;
-- 3 rows

-- 5. Show all patients where the room_type is 'ICU' AND billing_amount is greater than ₱150,000.
SELECT patient_name, room_type, billing_amount
FROM patients
WHERE room_type = "ICU" AND billing_amount > 150000
-- 9 rows

--PART B

-- 6. Show all patients whose age is BETWEEN 18 AND 35.
SELECT patient_name, age
FROM patients
WHERE age BETWEEN 18 AND 35;
--12 rows

--7Show all patients admitted in Q1 2025 (admission_date BETWEEN '2025-01-01' AND '2025-03-31').
SELECT patient_name, admission_date
FROM patients
WHERE admission_date BETWEEN '2025-01-01' AND '2025-03-31';
--17 rows

--8 Show all patients where the department is IN ('Cardiology', 'Oncology', 'Neurology').
SELECT patient_name, department
FROM patients
WHERE department IN ('Cardiology', 'Oncology', 'Neurology')
--23 rows

--9. Show all patients whose diagnosis starts with the word 'Heart' (use LIKE).
SELECT patient_name, diagnosis
FROM patients
WHERE diagnosis LIKE "Heart%"
--6 rows

-- 10 Show all patients whose doctor_name contains 'Tan' anywhere in the name.
SELECT patient_name, doctor_name
FROM patients
WHERE doctor_name LIKE "%Tan%"
--13 rows

--PART C
--11 Show all patients sorted by billing_amount from highest to lowest (DESC).
SELECT patient_name, billing_amount
FROM patients
ORDER BY billing_amount DESC
-- 50 rows

--12. Show the TOP 5 most expensive admissions (highest billing_amount). Use LIMIT.
SELECT patient_name, billing_amount
FROM patients
ORDER BY billing_amount DESC
LIMIT 5;
--5 rows
 
--13 Show all Pediatrics patients sorted by admission_date oldest first (ASC).
SELECT patient_name, admission_date
FROM patients
ORDER By admission_date ASC;
--50 rows
--14 Show the 10 most recent admissions (sort by admission_date newest first, then LIMIT 10).
SELECT patient_name, admission_date
FROM patients
ORDER BY admission_date DESC
LIMIT 10
-- 10 rows

--15 Show all patients from Metro Manila cities (Manila, Makati, Quezon City, Pasig), sorted by
--department A–Z, then by billing_amount highest first.

SELECT patient_name, city, billing_amount, department
FROM patients
WHERE city IN ('Manila', 'Makati', 'Quezon City', 'Pasig')
ORDER BY department ASC, billing_amount DESC
--28 rows

--Activity 2: Real-World Hospital Query Scenarios
/* Scenario 1: ICU Critical Care Report (8 points)
The medical director needs an urgent report of all patients currently in the ICU whose status is 'Critical'.
Show their patient_name, age, diagnosis, doctor_name, and billing_amount. Sort by billing_amount from
highest to lowest.
Write your query and interpretation. */
SELECT patient_name, age, diagnosis, doctor_name, billing_amount, status
FROM patients
WHERE status = "Critical"
ORDER BY billing_amount DESC
--13 orws


--Scenario 2: Senior Citizen Care Analysis (8 points)
/* The Geriatrics committee is studying admissions of senior patients. Show all patients whose age is
BETWEEN 60 AND 75 AND whose department is in ('Cardiology', 'Oncology', 'Neurology'). Show
patient_name, age, department, diagnosis, and status. Sort by age (oldest first).
Write your query and interpretation. */
SELECT patient_name, age, department, diagnosis, status
FROM patients
WHERE department IN ('Cardiology', 'Oncology', 'Neurology')
    AND  age BETWEEN 60 AND 75
ORDER BY age DESC
/* 
Scenario 3: High-Value Billing Review (8 points)
The finance department needs to flag high-value admissions for insurance audit. Show all patients whose
billing_amount is BETWEEN ₱100,000 AND ₱250,000 AND whose room_type is 'Private' OR 'ICU'. Show
patient_name, room_type, billing_amount, and department. Sort by billing_amount (highest first), then
LIMIT the results to the TOP 10.
Write your query and interpretation. */

SELECT patient_name, room_type, billing_amount, department
FROM patients
WHERE billing_amount BETWEEN 100000 AND 250000 AND room_type = 'Private' OR 'ICU'
ORDER BY billing_amount DESC

/* Scenario 4: Diagnosis Pattern Search (8 points)
A research team is studying cancer cases across the hospital. Search the patients table for all patients
whose diagnosis contains the word 'Cancer' (use LIKE). Show patient_name, age, gender, diagnosis, and
billing_amount. Sort the results by age (youngest first).
Write your query and interpretation. */

SELECT patient_name, age, gender, diagnosis, billing_amount
FROM patients
WHERE diagnosis LIKE "%Cancer%"
ORDER BY age ASC

/* Scenario 5: Recent Admissions Dashboard (8 points)
The front-desk supervisor wants a quick dashboard of the most recent admissions from Q3 2025 (July 1 –
September 30). Show all patients admitted in this period whose status is 'Discharged' OR 'Stable'. Display
patient_name, admission_date, department, room_type, and status. Sort by admission_date (newest
first), then LIMIT to 15 records.
Write your query and interpretation. */
SELECT patient_name, admission_date, department, room_type, status
FROM patients
WHERE admission_date BETWEEN '2025-07-01' AND '2025-09-30' 
AND status = 'Discharged' OR 'Stable' 
LIMIT 15;
