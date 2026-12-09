-- Generates 150,000 synthetic appointment records.
-- Run once on an empty appointments table.
-- The data is synthetic and is not real patient information.

INSERT INTO appointments (
    appointment_id,
    patient_id,
    provider_id,
    appointment_date,
    booking_date,
    appointment_day,
    time_slot,
    visit_type,
    appointment_status,
    lead_days,
    patient_age,
    gender
)
SELECT
    gs::BIGINT AS appointment_id,
    (1 + ((gs * 37 + gs / 100) % 30000))::INT AS patient_id,
    (1 + (gs % 35))::INT AS provider_id,
    DATE '2024-01-01' + (gs % 730)::INT AS appointment_date,
    DATE '2024-01-01' + (gs % 730)::INT - (1 + gs % 30)::INT AS booking_date,
    TRIM(TO_CHAR(DATE '2024-01-01' + (gs % 730)::INT, 'Day')) AS appointment_day,
    CASE
        WHEN gs % 3 = 0 THEN 'Morning'
        WHEN gs % 3 = 1 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_slot,
    CASE
        WHEN gs % 4 = 0 THEN 'Follow-up'
        WHEN gs % 4 = 1 THEN 'Consultation'
        WHEN gs % 4 = 2 THEN 'Specialist'
        ELSE 'Routine'
    END AS visit_type,
    CASE
        WHEN gs % 10 = 0 THEN 'No-Show'
        WHEN gs % 10 = 1 THEN 'Cancelled'
        ELSE 'Completed'
    END AS appointment_status,
    (1 + gs % 30)::INT AS lead_days,
    (18 + gs % 63)::INT AS patient_age,
    CASE WHEN gs % 2 = 0 THEN 'Male' ELSE 'Female' END AS gender
FROM generate_series(1, 150000) AS gs;
