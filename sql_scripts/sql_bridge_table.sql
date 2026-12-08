USE protest_db;

SELECT * FROM protests;
SELECT * FROM campaigns;
SELECT * FROM countries;


SELECT DISTINCT protestsize
FROM protests
LIMIT 30;


-- Top 10 countries by number of protests
SELECT c.country, COUNT(*) AS num_protests
FROM protests p
JOIN countries c ON p.country_id = c.country_id
GROUP BY c.country
ORDER BY num_protests DESC
LIMIT 10;

-- Top 10 region by number of protests
SELECT c.region, COUNT(*) AS num_protests
FROM protests p
JOIN countries c ON p.country_id = c.country_id
GROUP BY c.region
ORDER BY num_protests DESC
LIMIT 10;