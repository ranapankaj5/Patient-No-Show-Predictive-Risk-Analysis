CREATE TABLE IF NOT EXISTS appointments (
    appointment_id BIGINT PRIMARY KEY,
    patient_id INT NOT NULL,
    provider_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    booking_date DATE NOT NULL,
    appointment_day VARCHAR(15),
    time_slot VARCHAR(20),
    visit_type VARCHAR(30),
    appointment_status VARCHAR(20),
    lead_days INT,
    patient_age INT,
    gender VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
