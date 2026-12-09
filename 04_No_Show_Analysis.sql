-- Reproducible synthetic outcome assignment.
-- This creates a predefined cohort pattern for demonstrating the CV target:
-- patient IDs 1-6000 are assigned a higher no-show probability.
-- This is a rule-based synthetic scenario, not a trained prediction model.

UPDATE appointments
SET appointment_status =
    CASE
        WHEN patient_id <= 6000
             AND MOD(
                 appointment_id * 7919::BIGINT
                 + patient_id::BIGINT * 104729,
                 1000
             ) < 200
        THEN 'No-Show'
        WHEN patient_id > 6000
             AND MOD(
                 appointment_id * 7919::BIGINT
                 + patient_id::BIGINT * 104729,
                 1000
             ) < 75
        THEN 'No-Show'
        WHEN patient_id <= 6000
             AND MOD(
                 appointment_id * 7919::BIGINT
                 + patient_id::BIGINT * 104729,
                 1000
             ) < 300
        THEN 'Cancelled'
        WHEN patient_id > 6000
             AND MOD(
                 appointment_id * 7919::BIGINT
                 + patient_id::BIGINT * 104729,
                 1000
             ) < 175
        THEN 'Cancelled'
        ELSE 'Completed'
    END;

-- Overall no-show rate.
SELECT
    COUNT(*) AS total_appointments,
    COUNT(*) FILTER (WHERE appointment_status = 'No-Show') AS no_show_appointments,
    ROUND(
        COUNT(*) FILTER (WHERE appointment_status = 'No-Show') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS no_show_rate
FROM appointments;

-- No-show patterns by day, slot and visit type.
SELECT
    appointment_day,
    time_slot,
    visit_type,
    COUNT(*) AS total_appointments,
    COUNT(*) FILTER (WHERE appointment_status = 'No-Show') AS missed_appointments,
    ROUND(
        COUNT(*) FILTER (WHERE appointment_status = 'No-Show') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS no_show_rate
FROM appointments
GROUP BY appointment_day, time_slot, visit_type
ORDER BY no_show_rate DESC
LIMIT 15;
