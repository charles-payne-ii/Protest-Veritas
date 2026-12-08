USE protest_db;

SELECT * FROM protests;
SELECT * FROM campaigns;
SELECT * FROM countries;


SELECT COUNT(protestsize)
FROM protests
LIMIT 30;

SELECT 
    SUM(participants_num) AS 'Total_participants', 
    MIN(participants_num) AS 'Minimum_participants',
    MAX(participants_num) AS 'Maximum_participants',
    AVG(participants_num) AS 'Average_participants'
FROM protests;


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

-- Dates max and min
SELECT DATEDIFF(MAX(end_date), MIN(start_date))/365 AS years_covered
FROM protests;

-- -- CHALLENGE 2
-- 1. Using the protest table, determine;
-- 1.1. The total number of protests.
-- 1.2. The number of protests at each protestsize
-- 1.3. The number of protests at each protestsize, sorting the results in descending order of the number of films.

SELECT COUNT(protest_id) AS num_protests
FROM protests;

SELECT protestsize, COUNT(protest_id)
FROM protests
GROUP BY protestsize
ORDER BY count(protest_id) DESC;

-- Protests by demand, top 10 countries + issue combinations only
WITH top_countries AS (
    SELECT country_id, COUNT(*) AS total_protests
    FROM protests
    GROUP BY country_id
    ORDER BY total_protests DESC
    LIMIT 10
)
SELECT c.country, k.protesterdemand1, COUNT(*) AS num_protests
FROM protests p
JOIN top_countries t ON p.country_id = t.country_id
JOIN countries c ON p.country_id = c.country_id
JOIN campaigns k ON p.campaign_id = k.campaign_id
GROUP BY c.country, k.protesterdemand1
ORDER BY num_protests DESC
LIMIT 10;

-- Protests by demand, top 10 responses for countries + issue combinations only
WITH top_countries AS (
    SELECT country_id, COUNT(*) AS total_protests
    FROM protests
    GROUP BY country_id
    ORDER BY total_protests DESC
    LIMIT 10
)
SELECT c.country, k.protesterdemand1, COUNT(*) AS num_protests
FROM protests p
JOIN top_countries t ON p.country_id = t.country_id
JOIN countries c ON p.country_id = c.country_id
JOIN campaigns k ON p.campaign_id = k.campaign_id
GROUP BY c.country, k.protesterdemand1
ORDER BY num_protests DESC
LIMIT 10;

-- Top 10 country and demand pairs, violent state responses only
WITH top_countries AS (
    SELECT country_id, COUNT(*) AS total_protests
    FROM protests
    WHERE stateviolentresponse = 1
    GROUP BY country_id
    ORDER BY total_protests DESC
    LIMIT 10
)
SELECT c.country, k.protesterdemand1, COUNT(*) AS num_protests
FROM protests p
JOIN top_countries t ON p.country_id = t.country_id
JOIN countries c ON p.country_id = c.country_id
JOIN campaigns k ON p.campaign_id = k.campaign_id
WHERE p.stateviolentresponse = 1
GROUP BY c.country, k.protesterdemand1
ORDER BY num_protests DESC
LIMIT 10;

-- Top 10 country and demand pairs, violent protester responses only
WITH top_countries AS (
    SELECT country_id, COUNT(*) AS total_protests
    FROM protests
    WHERE protesterviolence = 1
    GROUP BY country_id
    ORDER BY total_protests DESC
    LIMIT 10
)
SELECT c.country, k.protesterdemand1, COUNT(*) AS num_protests
FROM protests p
JOIN top_countries t ON p.country_id = t.country_id
JOIN countries c ON p.country_id = c.country_id
JOIN campaigns k ON p.campaign_id = k.campaign_id
WHERE p.protesterviolence = 1
GROUP BY c.country, k.protesterdemand1
ORDER BY num_protests DESC
LIMIT 10;

-- SORT BY COUNTRIES WITH GREAT NUMBER OF SUSTAINED PROTESTS
SELECT * FROM campaigns;

-- SORT BY COUNTRIES WITH GREAT NUMBER OF SUSTAINED PROTESTS
SELECT num_protests, COUNT(num_protests) AS num_protests
FROM campaigns
GROUP BY num_protests
ORDER BY count(num_protests) DESC;

-- SORT BY COUNTRIES WITH GREAT NUMBER OF SUSTAINED PROTESTS
SELECT duration_days, COUNT(duration_days) AS protest_duration
FROM campaigns
GROUP BY duration_days
ORDER BY duration_days DESC;

-- Countries with the longest sustained campaigns
SELECT c.country, MAX(k.duration_days) AS longest_campaign
FROM campaigns k
JOIN countries c ON k.country_id = c.country_id
GROUP BY c.country
ORDER BY longest_campaign DESC
LIMIT 10;