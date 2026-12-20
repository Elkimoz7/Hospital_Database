Create Table Departments (
    department_id number(5) generated always as identity primary key,
    department_name varchar2(50) not null,
    department_email varchar2(80),
    department_phone varchar2(20),
    location varchar2(60),
    floor number(2),
    manager_name varchar2(80),
    doctor_id number(5)
);

Create Table Doctors (
    doctor_id number(5) generated always as identity primary key,
    doctor_name varchar2(80) not null,
    doctor_email varchar2(80),
    doctor_phone varchar2(20),
    specialization varchar2(50),
    salary number(10,2),
    bonus number(10,2) Default 0,
    hire_date DATE,
    department_id number(5) not null,
    Constraint fk_doctors_departments
        Foreign Key (department_id) References Departments(department_id)
);

Alter Table Departments
    Add Constraint fk_departments_doctors
        Foreign Key (doctor_id) References Doctors(doctor_id);



Create Table Rooms (
    room_id number(5) generated always as identity primary key,
    room_number varchar2(10) not null,
    room_type varchar2(20),
    floor number(2),
    price_per_day number(8,2)
);


Create Table Patient (
    patient_id number(5) generated always as identity primary key,
    first_name varchar2(40) not null,
    last_name varchar2(40) not null,
    gender varchar2(10),
    birth_date DATE,
    blood_type varchar2(3),
    address varchar2(100),
    patient_email varchar2(80),
    patient_phone varchar2(20),
    room_id number(5),
    Constraint fk_patient_room
        Foreign Key (room_id) References Rooms(room_id)

);

Create Table Appointments (
    appointment_id number(5) generated always as identity primary key,
    appointment_date DATE not null,
    appointment_time varchar2(10) not null,
    patient_id number(5) not null,
    doctor_id number(5) not null,
    Constraint fk_appointments_patient
        Foreign Key (patient_id) References Patient(patient_id),
    Constraint fk_appointments_doctor
        Foreign Key (doctor_id) References Doctors(doctor_id)
);


INSERT INTO Departments (department_name, department_email, department_phone, location, floor)
SELECT 'Cardiology', 'cardiology@hospital.com', '02233920640', 'Building C', 1 FROM dual UNION ALL
SELECT 'Neurology', 'neurology@hospital.com', '02232278493', 'Building B', 6 FROM dual UNION ALL
SELECT 'Orthopedics', 'orthopedics@hospital.com', '02215443432', 'Building C', 3 FROM dual UNION ALL
SELECT 'Pediatrics', 'pediatrics@hospital.com', '02274879362', 'Building B', 1 FROM dual UNION ALL
SELECT 'Oncology', 'oncology@hospital.com', '02274610404', 'Building A', 6 FROM dual UNION ALL
SELECT 'Radiology', 'radiology@hospital.com', '02237572973', 'Building A', 6 FROM dual UNION ALL
SELECT 'Emergency', 'emergency@hospital.com', '02266726352', 'Building B', 6 FROM dual UNION ALL
SELECT 'Dermatology', 'dermatology@hospital.com', '02225666553', 'Building D', 1 FROM dual UNION ALL
SELECT 'Gynecology', 'gynecology@hospital.com', '02244491709', 'Building C', 0 FROM dual UNION ALL
SELECT 'Urology', 'urology@hospital.com', '02211701417', 'Building C', 4 FROM dual UNION ALL
SELECT 'Ophthalmology', 'ophthalmology@hospital.com', '02263037266', 'Building B', 1 FROM dual UNION ALL
SELECT 'ENT', 'ent@hospital.com', '02225727919', 'Building A', 0 FROM dual UNION ALL
SELECT 'Psychiatry', 'psychiatry@hospital.com', '02226861257', 'Building D', 4 FROM dual UNION ALL
SELECT 'Nephrology', 'nephrology@hospital.com', '02294524306', 'Building A', 0 FROM dual UNION ALL
SELECT 'Gastroenterology', 'gastroenterology@hospital.com', '02294944979', 'Building B', 5 FROM dual UNION ALL
SELECT 'Endocrinology', 'endocrinology@hospital.com', '02244141009', 'Building A', 0 FROM dual UNION ALL
SELECT 'Pulmonology', 'pulmonology@hospital.com', '02277428771', 'Building D', 6 FROM dual UNION ALL
SELECT 'Rheumatology', 'rheumatology@hospital.com', '02210647643', 'Building A', 2 FROM dual UNION ALL
SELECT 'Hematology', 'hematology@hospital.com', '02259694445', 'Building A', 2 FROM dual UNION ALL
SELECT 'Anesthesiology', 'anesthesiology@hospital.com', '02271098183', 'Building A', 6 FROM dual UNION ALL
SELECT 'General Surgery', 'generalsurgery@hospital.com', '02254233626', 'Building B', 1 FROM dual UNION ALL
SELECT 'Plastic Surgery', 'plasticsurgery@hospital.com', '02276861575', 'Building D', 3 FROM dual UNION ALL
SELECT 'Neurosurgery', 'neurosurgery@hospital.com', '02299072746', 'Building B', 6 FROM dual UNION ALL
SELECT 'Cardiac Surgery', 'cardiacsurgery@hospital.com', '02251583629', 'Building A', 0 FROM dual UNION ALL
SELECT 'Pathology', 'pathology@hospital.com', '02207010532', 'Building D', 5 FROM dual UNION ALL
SELECT 'Physiotherapy', 'physiotherapy@hospital.com', '02205295861', 'Building C', 6 FROM dual UNION ALL
SELECT 'Dentistry', 'dentistry@hospital.com', '02258090213', 'Building A', 2 FROM dual UNION ALL
SELECT 'Intensive Care', 'intensivecare@hospital.com', '02267647679', 'Building D', 0 FROM dual UNION ALL
SELECT 'Nutrition', 'nutrition@hospital.com', '02287329016', 'Building D', 6 FROM dual UNION ALL
SELECT 'Laboratory', 'laboratory@hospital.com', '02292872673', 'Building A', 1 FROM dual;


INSERT INTO Rooms (room_number, room_type, floor, price_per_day)
SELECT '501', 'VIP', 5, 3300.00 FROM dual UNION ALL
SELECT '2701', 'Single', 27, 1200.00 FROM dual UNION ALL
SELECT '1401', 'Suite', 14, 5150.00 FROM dual UNION ALL
SELECT '301', 'Suite', 3, 4050.00 FROM dual UNION ALL
SELECT '1101', 'Single', 11, 1550.00 FROM dual UNION ALL
SELECT '1001', 'Double', 10, 700.00 FROM dual UNION ALL
SELECT '3001', 'Single', 30, 1350.00 FROM dual UNION ALL
SELECT '2501', 'Single', 25, 1700.00 FROM dual UNION ALL
SELECT '1301', 'Suite', 13, 4400.00 FROM dual UNION ALL
SELECT '1801', 'Suite', 18, 5550.00 FROM dual UNION ALL
SELECT '2901', 'Single', 29, 1300.00 FROM dual UNION ALL
SELECT '701', 'Double', 7, 800.00 FROM dual UNION ALL
SELECT '1601', 'Double', 16, 700.00 FROM dual UNION ALL
SELECT '1901', 'Double', 19, 750.00 FROM dual UNION ALL
SELECT '2201', 'Double', 22, 700.00 FROM dual UNION ALL
SELECT '401', 'Single', 4, 1350.00 FROM dual UNION ALL
SELECT '601', 'ICU', 6, 4700.00 FROM dual UNION ALL
SELECT '201', 'Suite', 2, 5350.00 FROM dual UNION ALL
SELECT '801', 'Suite', 8, 5650.00 FROM dual UNION ALL
SELECT '1501', 'VIP', 15, 2650.00 FROM dual UNION ALL
SELECT '101', 'Suite', 1, 5350.00 FROM dual UNION ALL
SELECT '1701', 'VIP', 17, 3350.00 FROM dual UNION ALL
SELECT '2101', 'VIP', 21, 2950.00 FROM dual UNION ALL
SELECT '2801', 'Suite', 28, 4650.00 FROM dual UNION ALL
SELECT '2301', 'Single', 23, 1650.00 FROM dual UNION ALL
SELECT '2601', 'Suite', 26, 4250.00 FROM dual UNION ALL
SELECT '1201', 'Single', 12, 1200.00 FROM dual UNION ALL
SELECT '2401', 'Double', 24, 700.00 FROM dual UNION ALL
SELECT '901', 'Single', 9, 1700.00 FROM dual UNION ALL
SELECT '2001', 'Single', 20, 1600.00 FROM dual;

INSERT INTO Doctors (doctor_name, doctor_email, doctor_phone, specialization, salary, bonus, hire_date, department_id)
SELECT 'Dr. Salma Samir', 'salma.samir@hospital.com', '01089139096', 'Cardiologist', 27000.00, 1800.00, DATE '2010-07-06', 1 FROM dual UNION ALL
SELECT 'Dr. Amr Abdelrahman', 'amr.abdelrahman@hospital.com', '01526037469', 'Neurologist', 28500.00, 1600.00, DATE '2023-09-23', 2 FROM dual UNION ALL
SELECT 'Dr. Rania Ali', 'rania.ali@hospital.com', '01226015055', 'Orthopedic Surgeon', 23500.00, 2300.00, DATE '2010-09-11', 3 FROM dual UNION ALL
SELECT 'Dr. Hossam Naguib', 'hossam.naguib@hospital.com', '01534213181', 'Pediatrician', 27000.00, 4700.00, DATE '2024-07-17', 4 FROM dual UNION ALL
SELECT 'Dr. Farida Mostafa', 'farida.mostafa@hospital.com', '01019466508', 'Oncologist', 19000.00, 2300.00, DATE '2017-02-09', 5 FROM dual UNION ALL
SELECT 'Dr. Mohamed Saeed', 'mohamed.saeed@hospital.com', '01070827899', 'Radiologist', 15500.00, 4600.00, DATE '2025-10-22', 6 FROM dual UNION ALL
SELECT 'Dr. Jana Salem', 'jana.salem@hospital.com', '01187602886', 'Emergency Physician', 25500.00, 300.00, DATE '2012-05-26', 7 FROM dual UNION ALL
SELECT 'Dr. Samir Naguib', 'samir.naguib@hospital.com', '01210577895', 'Dermatologist', 26500.00, 2900.00, DATE '2020-02-23', 8 FROM dual UNION ALL
SELECT 'Dr. Amira Naguib', 'amira.naguib@hospital.com', '01166507965', 'Gynecologist', 27500.00, 5000.00, DATE '2008-01-15', 9 FROM dual UNION ALL
SELECT 'Dr. Adel Ali', 'adel.ali@hospital.com', '01004223234', 'Urologist', 27000.00, 4900.00, DATE '2010-07-01', 10 FROM dual UNION ALL
SELECT 'Dr. Aya Ibrahim', 'aya.ibrahim@hospital.com', '01172861011', 'Ophthalmologist', 17500.00, 400.00, DATE '2016-10-09', 11 FROM dual UNION ALL
SELECT 'Dr. Mohamed Fathy', 'mohamed.fathy@hospital.com', '01023937116', 'ENT Specialist', 30000.00, 1300.00, DATE '2020-09-23', 12 FROM dual UNION ALL
SELECT 'Dr. Farida Fouad', 'farida.fouad@hospital.com', '01125486552', 'Psychiatrist', 30500.00, 3600.00, DATE '2018-06-16', 13 FROM dual UNION ALL
SELECT 'Dr. Sherif Fouad', 'sherif.fouad@hospital.com', '01153943694', 'Nephrologist', 18000.00, 1300.00, DATE '2020-12-22', 14 FROM dual UNION ALL
SELECT 'Dr. Amira Nabil', 'amira.nabil@hospital.com', '01245577299', 'Gastroenterologist', 28500.00, 1200.00, DATE '2017-11-22', 15 FROM dual UNION ALL
SELECT 'Dr. Samir Said', 'samir.said@hospital.com', '01247598251', 'Endocrinologist', 22000.00, 1000.00, DATE '2019-11-07', 16 FROM dual UNION ALL
SELECT 'Dr. Heba Samir', 'heba.samir@hospital.com', '01539249865', 'Pulmonologist', 24500.00, 3100.00, DATE '2012-05-17', 17 FROM dual UNION ALL
SELECT 'Dr. Khaled Reda', 'khaled.reda@hospital.com', '01037454990', 'Rheumatologist', 24000.00, 1100.00, DATE '2011-08-19', 18 FROM dual UNION ALL
SELECT 'Dr. Fatma Gaber', 'fatma.gaber@hospital.com', '01569961899', 'Hematologist', 28500.00, 4400.00, DATE '2017-10-14', 19 FROM dual UNION ALL
SELECT 'Dr. Hany Abdelrahman', 'hany.abdelrahman@hospital.com', '01263450047', 'Anesthesiologist', 30500.00, 2400.00, DATE '2011-11-15', 20 FROM dual UNION ALL
SELECT 'Dr. Hana Shawky', 'hana.shawky@hospital.com', '01203246512', 'General Surgeon', 24500.00, 1800.00, DATE '2020-09-14', 21 FROM dual UNION ALL
SELECT 'Dr. Amr Said', 'amr.said@hospital.com', '01077360776', 'Plastic Surgeon', 17000.00, 2400.00, DATE '2022-11-19', 22 FROM dual UNION ALL
SELECT 'Dr. Mona Gaber', 'mona.gaber@hospital.com', '01047003872', 'Neurosurgeon', 26000.00, 900.00, DATE '2019-11-09', 23 FROM dual UNION ALL
SELECT 'Dr. Omar Anwar', 'omar.anwar@hospital.com', '01577461023', 'Cardiac Surgeon', 24000.00, 2100.00, DATE '2012-03-02', 24 FROM dual UNION ALL
SELECT 'Dr. Heba Mahmoud', 'heba.mahmoud@hospital.com', '01257233084', 'Pathologist', 15500.00, 3000.00, DATE '2016-03-06', 25 FROM dual UNION ALL
SELECT 'Dr. Walid Salem', 'walid.salem@hospital.com', '01126896282', 'Physiotherapist', 16000.00, 3000.00, DATE '2024-11-14', 26 FROM dual UNION ALL
SELECT 'Dr. Mariam Gamal', 'mariam.gamal@hospital.com', '01007797882', 'Dentist', 26000.00, 3100.00, DATE '2021-01-03', 27 FROM dual UNION ALL
SELECT 'Dr. Amr Fahmy', 'amr.fahmy@hospital.com', '01168418282', 'Intensivist', 26500.00, 3300.00, DATE '2020-09-03', 28 FROM dual UNION ALL
SELECT 'Dr. Laila Fouad', 'laila.fouad@hospital.com', '01124025338', 'Nutritionist', 21500.00, 1700.00, DATE '2009-11-22', 29 FROM dual UNION ALL
SELECT 'Dr. Tarek Ezzat', 'tarek.ezzat@hospital.com', '01070056058', 'Clinical Pathologist', 21000.00, 2300.00, DATE '2009-12-18', 30 FROM dual UNION ALL
SELECT 'Dr. Reem Reda', 'reem.reda@hospital.com', '01560190705', 'Plastic Surgeon', 27000.00, 4600.00, DATE '2023-04-04', 22 FROM dual UNION ALL
SELECT 'Dr. Amr Salem', 'amr.salem@hospital.com', '01531351785', 'ENT Specialist', 24000.00, 5000.00, DATE '2013-02-21', 12 FROM dual UNION ALL
SELECT 'Dr. Doaa Gaber', 'doaa.gaber@hospital.com', '01299192654', 'Cardiac Surgeon', 25000.00, 1400.00, DATE '2016-06-16', 24 FROM dual UNION ALL
SELECT 'Dr. Ahmed Ibrahim', 'ahmed.ibrahim@hospital.com', '01056789777', 'Cardiologist', 17500.00, 1300.00, DATE '2025-04-25', 1 FROM dual UNION ALL
SELECT 'Dr. Nada Nasser', 'nada.nasser@hospital.com', '01140918254', 'Anesthesiologist', 25500.00, 1500.00, DATE '2023-12-25', 20 FROM dual UNION ALL
SELECT 'Dr. Omar Nabil', 'omar.nabil@hospital.com', '01524248880', 'Ophthalmologist', 27500.00, 3000.00, DATE '2023-10-19', 11 FROM dual UNION ALL
SELECT 'Dr. Nada Farouk', 'nada.farouk@hospital.com', '01102147367', 'Radiologist', 26500.00, 3100.00, DATE '2008-01-02', 6 FROM dual UNION ALL
SELECT 'Dr. Mostafa Fathy', 'mostafa.fathy@hospital.com', '01256752734', 'Gastroenterologist', 18000.00, 3900.00, DATE '2024-02-27', 15 FROM dual UNION ALL
SELECT 'Dr. Reem Ibrahim', 'reem.ibrahim@hospital.com', '01114083999', 'Oncologist', 20000.00, 3500.00, DATE '2019-08-28', 5 FROM dual UNION ALL
SELECT 'Dr. Mostafa Zaki', 'mostafa.zaki@hospital.com', '01202056536', 'Urologist', 20000.00, 1800.00, DATE '2011-12-12', 10 FROM dual UNION ALL
SELECT 'Dr. Dina Anwar', 'dina.anwar@hospital.com', '01223324204', 'Dermatologist', 15000.00, 3500.00, DATE '2021-05-24', 8 FROM dual UNION ALL
SELECT 'Dr. Hossam Ali', 'hossam.ali@hospital.com', '01094847344', 'Plastic Surgeon', 15500.00, 5000.00, DATE '2013-12-26', 22 FROM dual UNION ALL
SELECT 'Dr. Nada Nabil', 'nada.nabil@hospital.com', '01041526727', 'Psychiatrist', 18000.00, 2100.00, DATE '2014-07-05', 13 FROM dual UNION ALL
SELECT 'Dr. Ibrahim Saeed', 'ibrahim.saeed@hospital.com', '01291463200', 'General Surgeon', 27500.00, 600.00, DATE '2022-04-18', 21 FROM dual UNION ALL
SELECT 'Dr. Aya Samir', 'aya.samir@hospital.com', '01018453686', 'Pathologist', 24500.00, 2600.00, DATE '2008-02-17', 25 FROM dual UNION ALL
SELECT 'Dr. Mostafa Gamal', 'mostafa.gamal@hospital.com', '01166500122', 'Oncologist', 17500.00, 4500.00, DATE '2015-11-27', 5 FROM dual UNION ALL
SELECT 'Dr. Mona Gamal', 'mona.gamal@hospital.com', '01553518528', 'Cardiac Surgeon', 27000.00, 4500.00, DATE '2024-04-25', 24 FROM dual UNION ALL
SELECT 'Dr. Hany Hassan', 'hany.hassan@hospital.com', '01152699461', 'Emergency Physician', 28500.00, 700.00, DATE '2014-01-20', 7 FROM dual UNION ALL
SELECT 'Dr. Mariam Fathy', 'mariam.fathy@hospital.com', '01281101906', 'Oncologist', 31000.00, 3600.00, DATE '2024-10-26', 5 FROM dual UNION ALL
SELECT 'Dr. Youssef Mansour', 'youssef.mansour@hospital.com', '01071497304', 'Urologist', 17000.00, 400.00, DATE '2022-12-05', 10 FROM dual UNION ALL
SELECT 'Dr. Fatma Kamel', 'fatma.kamel@hospital.com', '01170436110', 'Pathologist', 22000.00, 4700.00, DATE '2016-07-10', 25 FROM dual UNION ALL
SELECT 'Dr. Amr Mostafa', 'amr.mostafa@hospital.com', '01534180991', 'Cardiologist', 26500.00, 4500.00, DATE '2021-08-14', 1 FROM dual UNION ALL
SELECT 'Dr. Sara Mostafa', 'sara.mostafa@hospital.com', '01040389322', 'Pediatrician', 24000.00, 600.00, DATE '2015-05-02', 4 FROM dual UNION ALL
SELECT 'Dr. Amr Zaki', 'amr.zaki@hospital.com', '01003674139', 'Nephrologist', 24000.00, 2700.00, DATE '2014-07-11', 14 FROM dual UNION ALL
SELECT 'Dr. Mona Abdelrahman', 'mona.abdelrahman@hospital.com', '01292670145', 'Plastic Surgeon', 23500.00, 2200.00, DATE '2017-05-01', 22 FROM dual UNION ALL
SELECT 'Dr. Mahmoud Saeed', 'mahmoud.saeed@hospital.com', '01516326566', 'Clinical Pathologist', 25500.00, 2400.00, DATE '2008-08-17', 30 FROM dual UNION ALL
SELECT 'Dr. Sara Abdelrahman', 'sara.abdelrahman@hospital.com', '01177943967', 'Cardiac Surgeon', 22000.00, 0.00, DATE '2020-05-08', 24 FROM dual UNION ALL
SELECT 'Dr. Hossam Ibrahim', 'hossam.ibrahim@hospital.com', '01211072296', 'Nephrologist', 16000.00, 100.00, DATE '2020-06-20', 14 FROM dual UNION ALL
SELECT 'Dr. Farida Naguib', 'farida.naguib@hospital.com', '01201305086', 'Intensivist', 22500.00, 2500.00, DATE '2015-07-17', 28 FROM dual UNION ALL
SELECT 'Dr. Tarek Anwar', 'tarek.anwar@hospital.com', '01569418005', 'Plastic Surgeon', 15500.00, 2600.00, DATE '2024-06-24', 22 FROM dual;


INSERT INTO Patient (first_name, last_name, gender, address, patient_phone, patient_email, birth_date, blood_type, room_id)
SELECT 'Nada', 'Saeed', 'Female', 'Giza', '01063534990', 'nada.saeed1@mail.com', DATE '1946-10-28', 'B+', NULL FROM dual UNION ALL
SELECT 'Karim', 'Gaber', 'Male', 'Assiut', '01173928458', 'karim.gaber2@mail.com', DATE '1979-04-15', 'B-', 6 FROM dual UNION ALL
SELECT 'Amira', 'Abdelrahman', 'Female', 'Luxor', '01105409309', 'amira.abdelrahman3@mail.com', DATE '1952-03-14', 'O+', 13 FROM dual UNION ALL
SELECT 'Samir', 'Fouad', 'Male', 'Mansoura', '01117371018', 'samir.fouad4@mail.com', DATE '1999-03-26', 'AB+', NULL FROM dual UNION ALL
SELECT 'Youssef', 'Said', 'Male', 'Mansoura', '01502743345', 'youssef.said5@mail.com', DATE '1947-12-12', 'O-', 25 FROM dual UNION ALL
SELECT 'Ramy', 'Zaki', 'Male', 'Aswan', '01005172579', 'ramy.zaki6@mail.com', DATE '2007-08-17', 'O+', NULL FROM dual UNION ALL
SELECT 'Hana', 'Adel', 'Female', 'Alexandria', '01516198549', 'hana.adel7@mail.com', DATE '1980-01-02', 'B-', 19 FROM dual UNION ALL
SELECT 'Nour', 'Reda', 'Female', 'Alexandria', '01014846644', 'nour.reda8@mail.com', DATE '1993-01-17', 'AB-', NULL FROM dual UNION ALL
SELECT 'Jana', 'Salem', 'Female', 'Assiut', '01293895472', 'jana.salem9@mail.com', DATE '1977-05-14', 'A+', NULL FROM dual UNION ALL
SELECT 'Reem', 'Nabil', 'Female', 'Cairo', '01042846312', 'reem.nabil10@mail.com', DATE '1959-03-27', 'AB-', 4 FROM dual UNION ALL
SELECT 'Nour', 'Fathy', 'Female', 'Tanta', '01568427430', 'nour.fathy11@mail.com', DATE '2002-04-19', 'AB+', NULL FROM dual UNION ALL
SELECT 'Mariam', 'Said', 'Female', 'Alexandria', '01570827592', 'mariam.said12@mail.com', DATE '1949-12-18', 'O-', 6 FROM dual UNION ALL
SELECT 'Walid', 'Mahmoud', 'Male', 'Suez', '01207277503', 'walid.mahmoud13@mail.com', DATE '1965-06-07', 'AB+', 29 FROM dual UNION ALL
SELECT 'Hany', 'Youssef', 'Male', 'Suez', '01184480477', 'hany.youssef14@mail.com', DATE '1992-03-04', 'A+', NULL FROM dual UNION ALL
SELECT 'Nada', 'Hany', 'Female', 'Fayoum', '01005961865', 'nada.hany15@mail.com', DATE '1969-06-03', 'O+', 30 FROM dual UNION ALL
SELECT 'Mohamed', 'Mansour', 'Male', 'Alexandria', '01585910225', 'mohamed.mansour16@mail.com', DATE '2015-06-02', 'B+', 16 FROM dual UNION ALL
SELECT 'Omar', 'Fahmy', 'Male', 'Zagazig', '01190941818', 'omar.fahmy17@mail.com', DATE '2007-02-09', 'A+', 21 FROM dual UNION ALL
SELECT 'Yasmin', 'Said', 'Female', 'Aswan', '01163281344', 'yasmin.said18@mail.com', DATE '1957-04-16', 'B-', 28 FROM dual UNION ALL
SELECT 'Heba', 'Farouk', 'Female', 'Aswan', '01158624455', 'heba.farouk19@mail.com', DATE '2021-08-13', 'AB+', 17 FROM dual UNION ALL
SELECT 'Aya', 'Fouad', 'Female', 'Alexandria', '01577106349', 'aya.fouad20@mail.com', DATE '2005-06-08', 'O+', 15 FROM dual UNION ALL
SELECT 'Amira', 'Naguib', 'Female', 'Zagazig', '01531237969', 'amira.naguib21@mail.com', DATE '1947-02-25', 'O+', NULL FROM dual UNION ALL
SELECT 'Sherif', 'Fouad', 'Male', 'Alexandria', '01102576615', 'sherif.fouad22@mail.com', DATE '2012-10-03', 'B-', 1 FROM dual UNION ALL
SELECT 'Amr', 'Gaber', 'Male', 'Suez', '01160749315', 'amr.gaber23@mail.com', DATE '1999-07-11', 'O-', 12 FROM dual UNION ALL
SELECT 'Yasmin', 'Hassan', 'Female', 'Fayoum', '01573703173', 'yasmin.hassan24@mail.com', DATE '2020-06-01', 'B+', 30 FROM dual UNION ALL
SELECT 'Doaa', 'Youssef', 'Female', 'Cairo', '01155575960', 'doaa.youssef25@mail.com', DATE '1975-08-21', 'B+', 3 FROM dual UNION ALL
SELECT 'Samir', 'Kamel', 'Male', 'Aswan', '01110551423', 'samir.kamel26@mail.com', DATE '1949-04-05', 'AB+', 9 FROM dual UNION ALL
SELECT 'Sherif', 'Hassan', 'Male', 'Ismailia', '01216431552', 'sherif.hassan27@mail.com', DATE '1968-11-20', 'B-', NULL FROM dual UNION ALL
SELECT 'Mona', 'Naguib', 'Female', 'Aswan', '01035373401', 'mona.naguib28@mail.com', DATE '1986-01-14', 'AB+', 25 FROM dual UNION ALL
SELECT 'Ibrahim', 'Said', 'Male', 'Ismailia', '01213846093', 'ibrahim.said29@mail.com', DATE '1981-09-17', 'B+', NULL FROM dual UNION ALL
SELECT 'Samir', 'Salem', 'Male', 'Aswan', '01573839384', 'samir.salem30@mail.com', DATE '1971-01-22', 'O-', NULL FROM dual UNION ALL
SELECT 'Reem', 'Anwar', 'Female', 'Assiut', '01138595913', 'reem.anwar31@mail.com', DATE '1994-02-10', 'A-', NULL FROM dual UNION ALL
SELECT 'Laila', 'Nabil', 'Female', 'Giza', '01253092911', 'laila.nabil32@mail.com', DATE '1960-03-05', 'O-', NULL FROM dual UNION ALL
SELECT 'Laila', 'Fathy', 'Female', 'Tanta', '01211284696', 'laila.fathy33@mail.com', DATE '1997-12-05', 'O+', 27 FROM dual UNION ALL
SELECT 'Amira', 'Hassan', 'Female', 'Mansoura', '01197122524', 'amira.hassan34@mail.com', DATE '1983-01-02', 'A-', 15 FROM dual UNION ALL
SELECT 'Ali', 'Abdelrahman', 'Male', 'Tanta', '01257863654', 'ali.abdelrahman35@mail.com', DATE '1956-11-01', 'B-', NULL FROM dual UNION ALL
SELECT 'Laila', 'Abdelrahman', 'Female', 'Luxor', '01230121769', 'laila.abdelrahman36@mail.com', DATE '2022-01-06', 'O-', 4 FROM dual UNION ALL
SELECT 'Khaled', 'Hassan', 'Male', 'Tanta', '01190037543', 'khaled.hassan37@mail.com', DATE '2022-03-08', 'AB+', 2 FROM dual UNION ALL
SELECT 'Adel', 'Fahmy', 'Male', 'Aswan', '01275950650', 'adel.fahmy38@mail.com', DATE '1990-11-22', 'A+', 22 FROM dual UNION ALL
SELECT 'Ibrahim', 'Anwar', 'Male', 'Luxor', '01257390288', 'ibrahim.anwar39@mail.com', DATE '1946-05-07', 'O-', NULL FROM dual UNION ALL
SELECT 'Sara', 'Reda', 'Female', 'Zagazig', '01065551345', 'sara.reda40@mail.com', DATE '2010-01-22', 'A+', NULL FROM dual UNION ALL
SELECT 'Fatma', 'Ibrahim', 'Female', 'Cairo', '01127964261', 'fatma.ibrahim41@mail.com', DATE '1959-03-16', 'AB-', 29 FROM dual UNION ALL
SELECT 'Ali', 'Ibrahim', 'Male', 'Aswan', '01581145450', 'ali.ibrahim42@mail.com', DATE '1983-04-09', 'A+', NULL FROM dual UNION ALL
SELECT 'Mahmoud', 'Ali', 'Male', 'Assiut', '01068054167', 'mahmoud.ali43@mail.com', DATE '2018-03-25', 'O+', 21 FROM dual UNION ALL
SELECT 'Ramy', 'Nabil', 'Male', 'Alexandria', '01570992609', 'ramy.nabil44@mail.com', DATE '1947-02-07', 'B+', NULL FROM dual UNION ALL
SELECT 'Reem', 'Youssef', 'Female', 'Suez', '01005394486', 'reem.youssef45@mail.com', DATE '1951-10-26', 'A+', NULL FROM dual UNION ALL
SELECT 'Mahmoud', 'Zaki', 'Male', 'Ismailia', '01237974037', 'mahmoud.zaki46@mail.com', DATE '2009-12-08', 'B-', 22 FROM dual UNION ALL
SELECT 'Nada', 'Shawky', 'Female', 'Cairo', '01261187315', 'nada.shawky47@mail.com', DATE '1977-10-13', 'A+', NULL FROM dual UNION ALL
SELECT 'Walid', 'Saeed', 'Male', 'Giza', '01287439197', 'walid.saeed48@mail.com', DATE '2000-05-12', 'B-', NULL FROM dual UNION ALL
SELECT 'Mona', 'Kamel', 'Female', 'Alexandria', '01579936579', 'mona.kamel49@mail.com', DATE '1966-08-20', 'O+', 20 FROM dual UNION ALL
SELECT 'Heba', 'Hany', 'Female', 'Cairo', '01551046631', 'heba.hany50@mail.com', DATE '2023-01-13', 'A+', 2 FROM dual UNION ALL
SELECT 'Ibrahim', 'Reda', 'Male', 'Tanta', '01223340285', 'ibrahim.reda51@mail.com', DATE '1960-05-09', 'A+', 9 FROM dual UNION ALL
SELECT 'Adel', 'Fathy', 'Male', 'Alexandria', '01049742932', 'adel.fathy52@mail.com', DATE '1960-02-28', 'B-', NULL FROM dual UNION ALL
SELECT 'Aya', 'Shawky', 'Female', 'Zagazig', '01248215720', 'aya.shawky53@mail.com', DATE '2016-02-05', 'AB+', NULL FROM dual UNION ALL
SELECT 'Farida', 'Nabil', 'Female', 'Suez', '01079642770', 'farida.nabil54@mail.com', DATE '2006-02-26', 'O-', 5 FROM dual UNION ALL
SELECT 'Heba', 'Abdelrahman', 'Female', 'Mansoura', '01113223603', 'heba.abdelrahman55@mail.com', DATE '1980-12-10', 'O+', 22 FROM dual UNION ALL
SELECT 'Aya', 'Gaber', 'Female', 'Zagazig', '01214179484', 'aya.gaber56@mail.com', DATE '2003-12-25', 'B+', 17 FROM dual UNION ALL
SELECT 'Walid', 'Adel', 'Male', 'Ismailia', '01081735826', 'walid.adel57@mail.com', DATE '1948-09-27', 'B-', NULL FROM dual UNION ALL
SELECT 'Rana', 'Kamel', 'Female', 'Tanta', '01128006005', 'rana.kamel58@mail.com', DATE '1952-03-23', 'AB+', NULL FROM dual UNION ALL
SELECT 'Mahmoud', 'Mansour', 'Male', 'Giza', '01251345465', 'mahmoud.mansour59@mail.com', DATE '1973-07-25', 'O-', 6 FROM dual UNION ALL
SELECT 'Mona', 'Said', 'Female', 'Tanta', '01579534233', 'mona.said60@mail.com', DATE '2008-06-10', 'AB+', 9 FROM dual UNION ALL
SELECT 'Khaled', 'Fathy', 'Male', 'Zagazig', '01521179554', 'khaled.fathy61@mail.com', DATE '2012-01-12', 'A+', 9 FROM dual UNION ALL
SELECT 'Youssef', 'Abdelrahman', 'Male', 'Cairo', '01065509252', 'youssef.abdelrahman62@mail.com', DATE '1963-06-16', 'A-', 29 FROM dual UNION ALL
SELECT 'Sara', 'Kamel', 'Female', 'Aswan', '01186133544', 'sara.kamel63@mail.com', DATE '2024-07-09', 'O-', 1 FROM dual UNION ALL
SELECT 'Mahmoud', 'Reda', 'Male', 'Assiut', '01069497039', 'mahmoud.reda64@mail.com', DATE '1974-07-22', 'B+', NULL FROM dual UNION ALL
SELECT 'Samir', 'Nabil', 'Male', 'Suez', '01174573871', 'samir.nabil65@mail.com', DATE '1989-07-25', 'A+', 5 FROM dual UNION ALL
SELECT 'Amira', 'Shawky', 'Female', 'Fayoum', '01042701480', 'amira.shawky66@mail.com', DATE '1990-11-03', 'A+', 3 FROM dual UNION ALL
SELECT 'Omar', 'Mansour', 'Male', 'Zagazig', '01006130004', 'omar.mansour67@mail.com', DATE '1973-08-28', 'A+', 6 FROM dual UNION ALL
SELECT 'Mostafa', 'Youssef', 'Male', 'Fayoum', '01193956207', 'mostafa.youssef68@mail.com', DATE '1998-05-15', 'O+', 27 FROM dual UNION ALL
SELECT 'Hana', 'Kamel', 'Female', 'Tanta', '01233079308', 'hana.kamel69@mail.com', DATE '1965-12-27', 'A-', NULL FROM dual UNION ALL
SELECT 'Laila', 'Youssef', 'Female', 'Giza', '01127102057', 'laila.youssef70@mail.com', DATE '1954-11-15', 'A+', 4 FROM dual UNION ALL
SELECT 'Amr', 'Youssef', 'Male', 'Assiut', '01217936611', 'amr.youssef71@mail.com', DATE '1988-10-20', 'O-', 4 FROM dual UNION ALL
SELECT 'Mohamed', 'Kamel', 'Male', 'Fayoum', '01190373191', 'mohamed.kamel72@mail.com', DATE '1953-12-09', 'B+', 23 FROM dual UNION ALL
SELECT 'Rania', 'Shawky', 'Female', 'Fayoum', '01192368206', 'rania.shawky73@mail.com', DATE '1978-03-17', 'B+', 24 FROM dual UNION ALL
SELECT 'Tarek', 'Farouk', 'Male', 'Tanta', '01575504381', 'tarek.farouk74@mail.com', DATE '2006-05-24', 'AB+', 11 FROM dual UNION ALL
SELECT 'Tarek', 'Ezzat', 'Male', 'Cairo', '01216232153', 'tarek.ezzat75@mail.com', DATE '1965-02-11', 'O-', 8 FROM dual UNION ALL
SELECT 'Mariam', 'Hassan', 'Female', 'Luxor', '01539553270', 'mariam.hassan76@mail.com', DATE '1986-01-04', 'O+', 16 FROM dual UNION ALL
SELECT 'Amr', 'Ali', 'Male', 'Aswan', '01013172224', 'amr.ali77@mail.com', DATE '1958-09-15', 'AB+', 27 FROM dual UNION ALL
SELECT 'Fatma', 'Fouad', 'Female', 'Cairo', '01152087874', 'fatma.fouad78@mail.com', DATE '1958-02-21', 'O+', 23 FROM dual UNION ALL
SELECT 'Sherif', 'Salem', 'Male', 'Fayoum', '01121609731', 'sherif.salem79@mail.com', DATE '1970-05-14', 'B-', 24 FROM dual UNION ALL
SELECT 'Omar', 'Adel', 'Male', 'Ismailia', '01247263201', 'omar.adel80@mail.com', DATE '1948-11-28', 'A-', NULL FROM dual UNION ALL
SELECT 'Rania', 'Kamel', 'Female', 'Cairo', '01187991575', 'rania.kamel81@mail.com', DATE '2008-11-02', 'A-', NULL FROM dual UNION ALL
SELECT 'Hassan', 'Salem', 'Male', 'Assiut', '01034869403', 'hassan.salem82@mail.com', DATE '1984-05-19', 'AB-', 2 FROM dual UNION ALL
SELECT 'Dina', 'Reda', 'Female', 'Fayoum', '01175489962', 'dina.reda83@mail.com', DATE '2006-07-03', 'A+', 5 FROM dual UNION ALL
SELECT 'Walid', 'Gaber', 'Male', 'Luxor', '01505452283', 'walid.gaber84@mail.com', DATE '2013-11-09', 'B+', NULL FROM dual UNION ALL
SELECT 'Salma', 'Gamal', 'Female', 'Luxor', '01023806733', 'salma.gamal85@mail.com', DATE '1951-05-20', 'O-', NULL FROM dual UNION ALL
SELECT 'Reem', 'Fouad', 'Female', 'Fayoum', '01074489064', 'reem.fouad86@mail.com', DATE '2005-01-07', 'AB+', 8 FROM dual UNION ALL
SELECT 'Reem', 'Mostafa', 'Female', 'Luxor', '01106393604', 'reem.mostafa87@mail.com', DATE '1979-10-07', 'A-', 25 FROM dual UNION ALL
SELECT 'Laila', 'Fouad', 'Female', 'Assiut', '01100852463', 'laila.fouad88@mail.com', DATE '1972-05-05', 'AB+', 28 FROM dual UNION ALL
SELECT 'Mariam', 'Reda', 'Female', 'Fayoum', '01228081549', 'mariam.reda89@mail.com', DATE '1987-12-25', 'A+', NULL FROM dual UNION ALL
SELECT 'Khaled', 'Said', 'Male', 'Alexandria', '01536382634', 'khaled.said90@mail.com', DATE '2005-10-27', 'A-', NULL FROM dual UNION ALL
SELECT 'Amira', 'Ezzat', 'Female', 'Tanta', '01048003365', 'amira.ezzat91@mail.com', DATE '2016-04-25', 'B+', NULL FROM dual UNION ALL
SELECT 'Yasmin', 'Nabil', 'Female', 'Alexandria', '01098300582', 'yasmin.nabil92@mail.com', DATE '1973-06-08', 'A+', NULL FROM dual UNION ALL
SELECT 'Rana', 'Naguib', 'Female', 'Fayoum', '01235028388', 'rana.naguib93@mail.com', DATE '1989-03-21', 'O+', 17 FROM dual UNION ALL
SELECT 'Ahmed', 'Mahmoud', 'Male', 'Fayoum', '01568108435', 'ahmed.mahmoud94@mail.com', DATE '1961-03-04', 'O+', 9 FROM dual UNION ALL
SELECT 'Hana', 'Youssef', 'Female', 'Aswan', '01540630353', 'hana.youssef95@mail.com', DATE '1984-11-14', 'A-', 25 FROM dual UNION ALL
SELECT 'Hassan', 'Hassan', 'Male', 'Aswan', '01253204673', 'hassan.hassan96@mail.com', DATE '2021-07-14', 'B-', 21 FROM dual UNION ALL
SELECT 'Laila', 'Ezzat', 'Female', 'Alexandria', '01556993480', 'laila.ezzat97@mail.com', DATE '1980-08-14', 'A-', 16 FROM dual UNION ALL
SELECT 'Tarek', 'Said', 'Male', 'Cairo', '01287337458', 'tarek.said98@mail.com', DATE '2014-06-08', 'O-', NULL FROM dual UNION ALL
SELECT 'Karim', 'Said', 'Male', 'Suez', '01505062772', 'karim.said99@mail.com', DATE '1979-01-07', 'B+', 12 FROM dual UNION ALL
SELECT 'Youssef', 'Ezzat', 'Male', 'Suez', '01530221447', 'youssef.ezzat100@mail.com', DATE '1956-08-12', 'AB-', 13 FROM dual UNION ALL
SELECT 'Mohamed', 'Anwar', 'Male', 'Zagazig', '01003075783', 'mohamed.anwar101@mail.com', DATE '2017-03-12', 'O+', 3 FROM dual UNION ALL
SELECT 'Nada', 'Gaber', 'Female', 'Cairo', '01262721657', 'nada.gaber102@mail.com', DATE '2015-05-15', 'AB-', 20 FROM dual UNION ALL
SELECT 'Sherif', 'Samir', 'Male', 'Suez', '01248561213', 'sherif.samir103@mail.com', DATE '1971-12-09', 'B+', 14 FROM dual UNION ALL
SELECT 'Farida', 'Salem', 'Female', 'Assiut', '01299568759', 'farida.salem104@mail.com', DATE '1950-11-04', 'B+', NULL FROM dual UNION ALL
SELECT 'Khaled', 'Zaki', 'Male', 'Ismailia', '01185826393', 'khaled.zaki105@mail.com', DATE '1965-10-21', 'B+', NULL FROM dual UNION ALL
SELECT 'Omar', 'Hassan', 'Male', 'Ismailia', '01553275165', 'omar.hassan106@mail.com', DATE '1961-09-19', 'AB+', 5 FROM dual UNION ALL
SELECT 'Hana', 'Zaki', 'Female', 'Aswan', '01064162696', 'hana.zaki107@mail.com', DATE '1945-11-14', 'B+', NULL FROM dual UNION ALL
SELECT 'Jana', 'Ali', 'Female', 'Luxor', '01243473441', 'jana.ali108@mail.com', DATE '2000-02-21', 'O+', 1 FROM dual UNION ALL
SELECT 'Nada', 'Kamel', 'Female', 'Assiut', '01586323142', 'nada.kamel109@mail.com', DATE '1962-07-10', 'B+', NULL FROM dual UNION ALL
SELECT 'Ahmed', 'Adel', 'Male', 'Tanta', '01226125619', 'ahmed.adel110@mail.com', DATE '1996-02-22', 'O+', 18 FROM dual UNION ALL
SELECT 'Walid', 'Fathy', 'Male', 'Alexandria', '01275371808', 'walid.fathy111@mail.com', DATE '1970-06-09', 'AB-', 20 FROM dual UNION ALL
SELECT 'Karim', 'Shawky', 'Male', 'Zagazig', '01150863792', 'karim.shawky112@mail.com', DATE '1993-03-11', 'O+', 15 FROM dual UNION ALL
SELECT 'Tarek', 'Naguib', 'Male', 'Suez', '01235303647', 'tarek.naguib113@mail.com', DATE '1977-07-16', 'AB-', 14 FROM dual UNION ALL
SELECT 'Mostafa', 'Abdelrahman', 'Male', 'Mansoura', '01050614618', 'mostafa.abdelrahman114@mail.com', DATE '1978-07-14', 'AB+', NULL FROM dual UNION ALL
SELECT 'Fatma', 'Gamal', 'Female', 'Tanta', '01217122319', 'fatma.gamal115@mail.com', DATE '2003-01-05', 'A-', NULL FROM dual UNION ALL
SELECT 'Farida', 'Hany', 'Female', 'Luxor', '01203419724', 'farida.hany116@mail.com', DATE '1969-09-26', 'A-', NULL FROM dual UNION ALL
SELECT 'Amr', 'Kamel', 'Male', 'Luxor', '01045345378', 'amr.kamel117@mail.com', DATE '1966-04-23', 'O+', 4 FROM dual UNION ALL
SELECT 'Mariam', 'Gaber', 'Female', 'Ismailia', '01023859498', 'mariam.gaber118@mail.com', DATE '1969-05-18', 'A+', 17 FROM dual UNION ALL
SELECT 'Ahmed', 'Gamal', 'Male', 'Tanta', '01164431148', 'ahmed.gamal119@mail.com', DATE '2023-01-16', 'B+', 6 FROM dual UNION ALL
SELECT 'Samir', 'Gaber', 'Male', 'Zagazig', '01163416187', 'samir.gaber120@mail.com', DATE '1985-06-20', 'A+', NULL FROM dual UNION ALL
SELECT 'Reem', 'Ezzat', 'Female', 'Tanta', '01547219481', 'reem.ezzat121@mail.com', DATE '2008-07-24', 'AB+', 18 FROM dual UNION ALL
SELECT 'Sara', 'Hany', 'Female', 'Aswan', '01520542405', 'sara.hany122@mail.com', DATE '1994-06-11', 'O+', NULL FROM dual UNION ALL
SELECT 'Karim', 'Youssef', 'Male', 'Cairo', '01535033512', 'karim.youssef123@mail.com', DATE '1946-12-07', 'O-', 19 FROM dual UNION ALL
SELECT 'Laila', 'Zaki', 'Female', 'Suez', '01585894938', 'laila.zaki124@mail.com', DATE '1961-11-03', 'B-', 26 FROM dual UNION ALL
SELECT 'Rania', 'Ali', 'Female', 'Cairo', '01078938415', 'rania.ali125@mail.com', DATE '2021-09-19', 'O+', NULL FROM dual UNION ALL
SELECT 'Samir', 'Nasser', 'Male', 'Aswan', '01521756240', 'samir.nasser126@mail.com', DATE '1956-10-07', 'A+', 5 FROM dual UNION ALL
SELECT 'Tarek', 'Reda', 'Male', 'Fayoum', '01110432480', 'tarek.reda127@mail.com', DATE '1978-07-03', 'B+', 26 FROM dual UNION ALL
SELECT 'Doaa', 'Gamal', 'Female', 'Assiut', '01081549937', 'doaa.gamal128@mail.com', DATE '1976-11-03', 'O+', 20 FROM dual UNION ALL
SELECT 'Hana', 'Saeed', 'Female', 'Alexandria', '01574049259', 'hana.saeed129@mail.com', DATE '1979-11-12', 'AB+', 19 FROM dual UNION ALL
SELECT 'Salma', 'Shawky', 'Female', 'Ismailia', '01026102162', 'salma.shawky130@mail.com', DATE '1963-02-27', 'B+', 1 FROM dual;

INSERT INTO Appointments (appointment_date, appointment_time, patient_id, doctor_id)
SELECT DATE '2026-12-14', '13:30', 94, 12 FROM dual UNION ALL
SELECT DATE '2026-12-14', '14:00', 103, 41 FROM dual UNION ALL
SELECT DATE '2026-12-16', '12:30', 88, 8 FROM dual UNION ALL
SELECT DATE '2026-12-18', '11:30', 84, 52 FROM dual UNION ALL
SELECT DATE '2026-12-19', '15:30', 24, 43 FROM dual UNION ALL
SELECT DATE '2026-12-20', '16:00', 69, 58 FROM dual UNION ALL
SELECT DATE '2026-12-22', '15:00', 107, 21 FROM dual UNION ALL
SELECT DATE '2026-12-23', '14:00', 30, 1 FROM dual UNION ALL
SELECT DATE '2026-12-27', '10:00', 46, 16 FROM dual UNION ALL
SELECT DATE '2026-12-29', '11:30', 86, 3 FROM dual UNION ALL
SELECT DATE '2026-12-31', '10:00', 75, 35 FROM dual UNION ALL
SELECT DATE '2026-12-31', '12:00', 125, 49 FROM dual UNION ALL
SELECT DATE '2027-01-01', '15:00', 120, 3 FROM dual UNION ALL
SELECT DATE '2027-01-02', '13:30', 15, 47 FROM dual UNION ALL
SELECT DATE '2027-01-05', '09:00', 4, 22 FROM dual UNION ALL
SELECT DATE '2027-01-05', '14:00', 35, 49 FROM dual UNION ALL
SELECT DATE '2027-01-06', '11:00', 9, 31 FROM dual UNION ALL
SELECT DATE '2027-01-07', '09:30', 83, 15 FROM dual UNION ALL
SELECT DATE '2027-01-11', '13:00', 20, 13 FROM dual UNION ALL
SELECT DATE '2027-01-11', '14:30', 82, 40 FROM dual UNION ALL
SELECT DATE '2027-01-11', '15:00', 126, 3 FROM dual UNION ALL
SELECT DATE '2027-01-15', '11:30', 41, 57 FROM dual UNION ALL
SELECT DATE '2027-01-17', '16:30', 39, 22 FROM dual UNION ALL
SELECT DATE '2027-01-19', '13:00', 114, 12 FROM dual UNION ALL
SELECT DATE '2027-01-22', '10:30', 25, 19 FROM dual UNION ALL
SELECT DATE '2027-01-22', '15:30', 112, 29 FROM dual UNION ALL
SELECT DATE '2027-01-27', '09:00', 8, 58 FROM dual UNION ALL
SELECT DATE '2027-01-27', '16:30', 84, 3 FROM dual UNION ALL
SELECT DATE '2027-02-01', '09:00', 126, 51 FROM dual UNION ALL
SELECT DATE '2027-02-03', '11:30', 126, 24 FROM dual UNION ALL
SELECT DATE '2027-02-05', '09:00', 114, 37 FROM dual UNION ALL
SELECT DATE '2027-02-06', '14:30', 79, 41 FROM dual UNION ALL
SELECT DATE '2027-02-07', '16:00', 6, 6 FROM dual UNION ALL
SELECT DATE '2027-02-08', '13:00', 45, 58 FROM dual UNION ALL
SELECT DATE '2027-02-09', '10:00', 112, 42 FROM dual UNION ALL
SELECT DATE '2027-02-11', '13:00', 123, 34 FROM dual UNION ALL
SELECT DATE '2027-02-13', '11:30', 35, 57 FROM dual UNION ALL
SELECT DATE '2027-02-14', '10:00', 63, 12 FROM dual UNION ALL
SELECT DATE '2027-02-16', '13:30', 115, 41 FROM dual UNION ALL
SELECT DATE '2027-02-18', '11:30', 37, 42 FROM dual UNION ALL
SELECT DATE '2027-02-19', '15:30', 16, 41 FROM dual UNION ALL
SELECT DATE '2027-02-20', '09:00', 109, 21 FROM dual UNION ALL
SELECT DATE '2027-02-20', '11:30', 124, 38 FROM dual UNION ALL
SELECT DATE '2027-02-20', '12:00', 60, 13 FROM dual UNION ALL
SELECT DATE '2027-02-21', '15:30', 27, 2 FROM dual UNION ALL
SELECT DATE '2027-02-22', '15:30', 9, 18 FROM dual UNION ALL
SELECT DATE '2027-02-23', '13:00', 4, 56 FROM dual UNION ALL
SELECT DATE '2027-02-24', '10:30', 39, 60 FROM dual UNION ALL
SELECT DATE '2027-02-25', '13:30', 24, 56 FROM dual UNION ALL
SELECT DATE '2027-02-26', '12:00', 5, 37 FROM dual;
