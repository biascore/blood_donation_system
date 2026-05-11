CREATE DATABASE IF NOT EXISTS blood_donation_system;

USE blood_donation_system;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    user_password VARCHAR(255) NOT NULL
);

CREATE TABLE person (
    p_id INT AUTO_INCREMENT PRIMARY KEY,
    p_name VARCHAR(100) NOT NULL,
    p_phone VARCHAR(15),
    p_blood_group VARCHAR(5) NOT NULL,
    p_gender ENUM('Male', 'Female', 'Other'),
    p_address TEXT,
    p_med_issues TEXT,
    p_dob DATE
);

CREATE TABLE stock (
    s_blood_group VARCHAR(5) PRIMARY KEY,
    quantity INT NOT NULL DEFAULT 0
);

CREATE TABLE donation (
    d_id INT AUTO_INCREMENT PRIMARY KEY,
    p_id INT NOT NULL,
    d_date DATE NOT NULL,
    d_time TIME NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT fk_donation_person
    FOREIGN KEY (p_id)
    REFERENCES person(p_id)
    ON DELETE CASCADE
);

CREATE TABLE receive (
    r_id INT AUTO_INCREMENT PRIMARY KEY,
    p_id INT NOT NULL,
    r_date DATE NOT NULL,
    r_hospital VARCHAR(100),
    quantity INT NOT NULL,

    CONSTRAINT fk_receive_person
    FOREIGN KEY (p_id)
    REFERENCES person(p_id)
    ON DELETE CASCADE,

    CONSTRAINT chk_receive_quantity
    CHECK (quantity > 0)
);