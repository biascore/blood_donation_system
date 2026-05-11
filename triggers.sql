USE blood_donation_system;

CREATE TRIGGER trg_donation_insert
AFTER INSERT ON donation
FOR EACH ROW
UPDATE stock
SET quantity = quantity + NEW.quantity
WHERE s_blood_group = (
    SELECT p_blood_group
    FROM person
    WHERE p_id = NEW.p_id
);

USE blood_donation_system;

CREATE TRIGGER trg_receive_insert
AFTER INSERT ON receive
FOR EACH ROW
UPDATE stock
SET quantity = quantity - NEW.quantity
WHERE s_blood_group = (
    SELECT p_blood_group
    FROM person
    WHERE p_id = NEW.p_id
);