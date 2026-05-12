-- Hospital Management System

-- 5.1 Patient Module
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address VARCHAR(200),
    disease VARCHAR(100)
);

-- 5.2 Doctor Module
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    phone VARCHAR(15),
    experience INT
);

-- 5.3 Appointment Module
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- 5.4 Billing Module
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5.5 Medicine Module
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    medicine_name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- 5.6 Staff Module
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100),
    role VARCHAR(50),
    phone VARCHAR(15),
    salary DECIMAL(10,2)
);

-- 5.7 Room Management Module
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    availability_status VARCHAR(20)
);

-- 8. SQL Operations Used

-- INSERT 
INSERT INTO Patients
VALUES (1, 'Rahul', 25, 'Male', '9876543210', 'Hyderabad', 'Fever');

-- SELECT 
SELECT * FROM Patients;

-- UPDATE 
UPDATE Patients
SET disease = 'Viral Fever'
WHERE patient_id = 1;

-- DELETE
DELETE FROM Patients
WHERE patient_id = 1;

-- 9. SQL Joins Used

-- INNER JOIN 
SELECT Patients.patient_name,
       Doctors.doctor_name,
       Appointments.appointment_date
FROM Appointments
INNER JOIN Patients
ON Appointments.patient_id = Patients.patient_id
INNER JOIN Doctors
ON Appointments.doctor_id = Doctors.doctor_id;
