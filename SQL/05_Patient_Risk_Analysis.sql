-- Patient-level summary and predefined cohort contribution.
-- The cohort definition is part of the synthetic data-generation scenario.

WITH patient_risk AS (
    SELECT
        patient_id,
        COUNT(*) AS total_visits,
        COUNT(*) FILTER (
            WHERE appointment_status = 'No-Show'
        ) AS missed_visits,
        CASE
            WHEN patient_id <= 6000 THEN 'High Risk'
            ELSE 'Low Risk'
        END AS risk_category
    FROM appointments
    GROUP BY patient_id
),
risk_summary AS (
    SELECT
        risk_category,
        COUNT(*) AS patients,
        SUM(total_visits) AS appointments,
        SUM(missed_visits) AS no_shows
    FROM patient_risk
    GROUP BY risk_category
)
SELECT
    risk_category,
    patients,
    appointments,
    no_shows,
    ROUND(
        no_shows * 100.0 / NULLIF(SUM(no_shows) OVER (), 0),
        2
    ) AS contribution_to_total_no_shows
FROM risk_summary
ORDER BY no_shows DESC;

-- Independent ranking: top 20% by observed patient no-show rate.
-- This ranking is different from the predefined cohort above and its
-- contribution should be reported from the actual query output.
WITH patient_summary AS (
    SELECT
        patient_id,
        COUNT(*) AS total_visits,
        COUNT(*) FILTER (
            WHERE appointment_status = 'No-Show'
        ) AS no_show_count,
        ROUND(
            COUNT(*) FILTER (WHERE appointment_status = 'No-Show') * 100.0
            / NULLIF(COUNT(*), 0),
            2
        ) AS no_show_rate
    FROM appointments
    GROUP BY patient_id
),
ranked_patients AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY no_show_rate DESC, no_show_count DESC,
                     total_visits DESC, patient_id
        ) AS patient_rank,
        COUNT(*) OVER () AS total_patients
    FROM patient_summary
),
risk_classification AS (
    SELECT
        *,
        CASE
            WHEN patient_rank <= CEIL(total_patients * 0.20)
                THEN 'Top 20% by observed rate'
            ELSE 'Remaining patients'
        END AS risk_category
    FROM ranked_patients
)
SELECT
    risk_category,
    COUNT(*) AS total_patients,
    SUM(total_visits) AS total_appointments,
    SUM(no_show_count) AS total_no_shows,
    ROUND(
        SUM(no_show_count) * 100.0
        / NULLIF(SUM(SUM(no_show_count)) OVER (), 0),
        2
    ) AS no_show_contribution_percentage
FROM risk_classification
GROUP BY risk_category
ORDER BY total_no_shows DESC;
