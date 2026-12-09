-- Basic data quality and volume checks.

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT appointment_id) AS unique_appointments,
    COUNT(DISTINCT patient_id) AS unique_patients,
    COUNT(DISTINCT provider_id) AS unique_providers,
    COUNT(*) FILTER (WHERE patient_id IS NULL) AS missing_patient_ids,
    COUNT(*) FILTER (WHERE appointment_date IS NULL) AS missing_appointment_dates,
    COUNT(*) FILTER (WHERE appointment_status IS NULL) AS missing_status,
    COUNT(*) FILTER (WHERE lead_days < 0) AS invalid_lead_days
FROM appointments;

-- Appointment status distribution.
SELECT
    appointment_status,
    COUNT(*) AS total_appointments,
    ROUND(
        COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (), 0),
        2
    ) AS percentage
FROM appointments
GROUP BY appointment_status
ORDER BY total_appointments DESC;
