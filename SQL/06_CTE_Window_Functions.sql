-- ROW_NUMBER(): sequence each patient's visits chronologically.
WITH patient_visit_ranking AS (
    SELECT
        patient_id,
        appointment_id,
        appointment_date,
        appointment_status,
        ROW_NUMBER() OVER (
            PARTITION BY patient_id
            ORDER BY appointment_date, appointment_id
        ) AS visit_number
    FROM appointments
)
SELECT *
FROM patient_visit_ranking
WHERE patient_id = 1
ORDER BY visit_number;

-- LAG(): compare each visit with the patient's previous appointment.
WITH previous_visit AS (
    SELECT
        patient_id,
        appointment_id,
        appointment_date,
        appointment_status,
        LAG(appointment_status) OVER (
            PARTITION BY patient_id
            ORDER BY appointment_date, appointment_id
        ) AS previous_visit_status
    FROM appointments
)
SELECT *
FROM previous_visit
WHERE previous_visit_status IS NOT NULL
ORDER BY patient_id, appointment_date, appointment_id
LIMIT 100;

-- CTE + CASE: patient-level risk tiers based on observed no-show rate.
WITH patient_summary AS (
    SELECT
        patient_id,
        COUNT(*) AS total_visits,
        COUNT(*) FILTER (
            WHERE appointment_status = 'No-Show'
        ) AS no_show_count,
        COUNT(*) FILTER (
            WHERE appointment_status = 'No-Show'
        ) * 100.0 / NULLIF(COUNT(*), 0) AS no_show_rate
    FROM appointments
    GROUP BY patient_id
)
SELECT
    patient_id,
    total_visits,
    no_show_count,
    ROUND(no_show_rate, 2) AS no_show_rate,
    CASE
        WHEN no_show_rate >= 20 THEN 'High Risk'
        WHEN no_show_rate >= 10 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_tier
FROM patient_summary
ORDER BY no_show_rate DESC, no_show_count DESC
LIMIT 100;
