USE protest_db;

-- Flat table for Tableau: one row per protest
SELECT p.protest_id, p.start_date, p.end_date, YEAR(p.start_date) AS year,
       c.country, c.region,
       p.participants_num, p.protestsize,
       p.protesterviolence, p.stateresponse1, p.stateviolentresponse,
       k.campaign_id, k.protesteridentity, k.protesterdemand1,
       k.num_protests, k.duration_days
FROM protests p
JOIN countries c ON p.country_id = c.country_id
JOIN campaigns k ON p.campaign_id = k.campaign_id;