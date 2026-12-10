-- Hospital Management System Database
-- Database: hospital_db

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;


-- 1. Patient Table

CREATE TABLE patient (
    patient_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT DEFAULT NULL,
    gender VARCHAR(10) DEFAULT NULL,
    contact VARCHAR(15) DEFAULT NULL,
    disease VARCHAR(100) DEFAULT NULL,
    PRIMARY KEY (patient_id)
) ENGINE=InnoDB;


-- 2. Doctor Table

CREATE TABLE doctor (
    doctor_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) DEFAULT NULL,
    contact VARCHAR(15) DEFAULT NULL,
    consultation_fee DOUBLE DEFAULT NULL,
    PRIMARY KEY (doctor_id)
) ENGINE=InnoDB;


-- 3. Appointment Table

CREATE TABLE appointment (
    appointment_id INT NOT NULL AUTO_INCREMENT,
    patient_id INT DEFAULT NULL,
    doctor_id INT DEFAULT NULL,
    appointment_date DATE DEFAULT NULL,
    status VARCHAR(20) DEFAULT 'Booked',
    PRIMARY KEY (appointment_id),
    KEY patient_id (patient_id),
    KEY doctor_id (doctor_id),
    CONSTRAINT appointment_ibfk_1
        FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    CONSTRAINT appointment_ibfk_2
        FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
) ENGINE=InnoDB;


-- 4. Billing Table

CREATE TABLE billing (
    bill_id INT NOT NULL AUTO_INCREMENT,
    patient_id INT DEFAULT NULL,
    appointment_id INT DEFAULT NULL,
    consultation_fee DOUBLE DEFAULT NULL,
    medicine_charges DOUBLE DEFAULT NULL,
    total_amount DOUBLE DEFAULT NULL,
    bill_date DATE DEFAULT NULL,
    PRIMARY KEY (bill_id),
    KEY patient_id (patient_id),
    KEY appointment_id (appointment_id),
    CONSTRAINT billing_ibfk_1
        FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    CONSTRAINT billing_ibfk_2
        FOREIGN KEY (appointment_id)
        REFERENCES appointment(appointment_id)
) ENGINE=InnoDB;
