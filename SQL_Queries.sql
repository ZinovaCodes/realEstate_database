USE real_estate_db;

SELECT p.property_name, COUNT(DISTINCT pc.contractor_id) AS contractor_count
FROM property AS p
JOIN property_contractor AS pc ON p.property_id = pc.property_id
GROUP BY p.property_id, p.property_name
HAVING COUNT(DISTINCT pc.contractor_id) = (
 SELECT MAX(cnt) FROM (
  SELECT COUNT(DISTINCT contractor_id) AS cnt
  FROM property_contractor GROUP BY property_id
 ) AS totals
)
ORDER BY p.property_id;

CREATE OR REPLACE VIEW commercial_leases AS
SELECT lease_id, property_id FROM lease WHERE lease_type = 'Commercial';

SELECT p.property_name
FROM property AS p
JOIN commercial_leases AS cl ON cl.property_id = p.property_id
WHERE NOT EXISTS (
 SELECT 1 FROM lease AS l
 WHERE l.property_id = p.property_id AND l.lease_type <> 'Commercial'
)
GROUP BY p.property_id, p.property_name
ORDER BY p.property_id;

SELECT c.contractor_name, COUNT(DISTINCT pc.property_id) AS properties_serviced
FROM contractor AS c
JOIN property_contractor AS pc ON c.contractor_id = pc.contractor_id
GROUP BY c.contractor_id, c.contractor_name
HAVING COUNT(DISTINCT pc.property_id) >= 2
ORDER BY c.contractor_id;

SELECT lease_id, category, SUM(amount) AS total_amount
FROM payment
GROUP BY lease_id, category
ORDER BY lease_id, category;

SELECT s.staff_id, s.staff_name
FROM staff_member AS s
LEFT JOIN maintenance_request AS m ON m.staff_id = s.staff_id
WHERE m.maintenance_request_id IS NULL
ORDER BY s.staff_id;
