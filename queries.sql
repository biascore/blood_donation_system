# show all donors
SELECT * FROM person;

# show all donations
SELECT * FROM donation;

# show all blood receivers
SELECT * FROM receive;

# show stock
SELECT * FROM stock;

# total donated blood per person
SELECT
    p.p_name,
    SUM(d.quantity) AS total_donated
FROM person p
JOIN donation d
ON p.p_id = d.p_id
GROUP BY p.p_name;

# total received blood per person
SELECT
    p.p_name,
    SUM(r.quantity) AS total_received
FROM person p
JOIN receive r
ON p.p_id = r.p_id
GROUP BY p.p_name;

# donors with blood group B+
SELECT *
FROM person
WHERE p_blood_group = 'B+';

# current stock greater than 0
SELECT *
FROM stock
WHERE quantity > 0;

# donation history with donor name
SELECT
    d.d_id,
    p.p_name,
    p.p_blood_group,
    d.quantity,
    d.d_date,
    d.d_time
FROM donation d
JOIN person p
ON d.p_id = p.p_id;

# receive history with patient name
SELECT
    r.r_id,
    p.p_name,
    p.p_blood_group,
    r.quantity,
    r.r_hospital,
    r.r_date
FROM receive r
JOIN person p
ON r.p_id = p.p_id;









