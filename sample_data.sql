USE blood_donation_system;

INSERT INTO users (username, user_password)
VALUES
('admin', 'admin123'),
('staff1', 'staff123');

USE blood_donation_system;

INSERT INTO person
(p_name, p_phone, p_blood_group, p_gender, p_address, p_med_issues, p_dob)
VALUES
('Rahul Sharma', '9999999999', 'A+', 'Male', 'Bangalore', 'None', '2002-01-01'),

('Anita Rao', '8888888888', 'O+', 'Female', 'Mumbai', 'Diabetes', '2001-05-10'),

('Kiran Patel', '7777777777', 'B+', 'Male', 'Delhi', 'None', '1999-09-20'),

('Sneha Iyer', '6666666666', 'AB+', 'Female', 'Chennai', 'Asthma', '2000-11-15');

USE blood_donation_system;

INSERT INTO donation
(p_id, d_date, d_time, quantity)
VALUES
(1, CURDATE(), CURTIME(), 2),
(2, CURDATE(), CURTIME(), 3),
(3, CURDATE(), CURTIME(), 1);


USE blood_donation_system;

INSERT INTO receive
(p_id, r_date, r_hospital, quantity)
VALUES
(1, CURDATE(), 'City Hospital', 1),
(3, CURDATE(), 'Apollo Hospital', 1);