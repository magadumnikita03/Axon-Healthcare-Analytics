USE healthcare_analytics;

-- EMR HEALTHCARE ANALYTICS PROJECT

-- 1. TOTAL REGISTERED PATIENTS
SELECT COUNT(*) AS total_patients
FROM patients;


-- 2. PATIENT GENDER DISTRIBUTION
SELECT 
    gender,
    COUNT(*) AS patient_count
FROM patients
GROUP BY gender
ORDER BY patient_count DESC;


-- 3. PATIENT STATUS DISTRIBUTION
SELECT 
    patient_status,
    COUNT(*) AS patient_count
FROM patients
GROUP BY patient_status
ORDER BY patient_count DESC;


-- 4. TOTAL HOSPITAL VISITS
SELECT COUNT(*) AS total_visits
FROM visits;


-- 5. UNIQUE PATIENTS WHO VISITED
SELECT 
    COUNT(DISTINCT patient_id) AS unique_patients_visited
FROM visits;


-- 6. VISIT TYPE ANALYSIS
SELECT 
    visit_type,
    COUNT(*) AS visit_count
FROM visits
GROUP BY visit_type
ORDER BY visit_count DESC;


-- 7. VISIT STATUS ANALYSIS
SELECT 
    visit_status,
    COUNT(*) AS visit_count
FROM visits
GROUP BY visit_status
ORDER BY visit_count DESC;


-- 8. MONTHLY VISIT TREND
SELECT 
    visit_year,
    visit_month,
    visit_month_name,
    COUNT(*) AS visit_count
FROM visits
GROUP BY visit_year, visit_month, visit_month_name
ORDER BY visit_year, visit_month;


-- 9. TOP 10 COMMON DIAGNOSES
SELECT 
    diagnosis,
    COUNT(*) AS diagnosis_count
FROM visits
GROUP BY diagnosis
ORDER BY diagnosis_count DESC
LIMIT 10;


-- 10. TOP 10 DOCTORS BY VISITS
SELECT 
    d.doctor_id,
    d.doctor_name,
    COUNT(v.visit_id) AS total_visits
FROM doctors d
LEFT JOIN visits v
    ON d.doctor_id = v.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_visits DESC
LIMIT 10;


-- 11. TREATMENT TYPE ANALYSIS
SELECT 
    treatment_type,
    COUNT(*) AS treatment_count
FROM treatments
GROUP BY treatment_type
ORDER BY treatment_count DESC;


-- 12. TREATMENT OUTCOME ANALYSIS
SELECT 
    outcome,
    COUNT(*) AS outcome_count
FROM treatments
GROUP BY outcome
ORDER BY outcome_count DESC;


-- 13. TOP 10 FREQUENT LAB TESTS
SELECT 
    test_name,
    COUNT(*) AS test_count
FROM lab_tests
GROUP BY test_name
ORDER BY test_count DESC
LIMIT 10;


-- 14. LAB TEST RESULT DISTRIBUTION
SELECT 
    test_result,
    COUNT(*) AS result_count
FROM lab_tests
GROUP BY test_result
ORDER BY result_count DESC;


-- 15. TOTAL BILLING SUMMARY
SELECT 
    ROUND(SUM(amount_billed), 2) AS total_billed,
    ROUND(SUM(insurance_covered), 2) AS insurance_covered_total,
    ROUND(SUM(patient_paid), 2) AS patient_paid_total,
    ROUND(SUM(outstanding), 2) AS outstanding_total
FROM billing;


-- 16. BILLING PAYMENT STATUS ANALYSIS
SELECT 
    payment_status,
    COUNT(*) AS bill_count,
    ROUND(SUM(amount_billed), 2) AS billed_amount,
    ROUND(SUM(outstanding), 2) AS outstanding_amount
FROM billing
GROUP BY payment_status
ORDER BY bill_count DESC;


-- 17. DEPARTMENT-WISE DOCTOR COUNT
SELECT 
    dep.department_name,
    COUNT(d.doctor_id) AS doctor_count
FROM departments dep
LEFT JOIN doctors d
    ON dep.department_id = d.department_id
GROUP BY dep.department_id, dep.department_name
ORDER BY doctor_count DESC;


-- 18. INSURANCE PROVIDER POLICY DISTRIBUTION
SELECT 
    provider_name,
    COUNT(*) AS policy_count
FROM insurance_policies
GROUP BY provider_name
ORDER BY policy_count DESC;


-- END

