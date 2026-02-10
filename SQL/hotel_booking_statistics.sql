DROP TABLE IF EXISTS hotel;

CREATE TABLE hotel (
    hotel TEXT,
    is_canceled INT,
    lead_time INT,
    arrival_date_year INT,
    arrival_date_month TEXT,
    stays_in_weekend_nights INT,
    stays_in_week_nights INT,
    adults INT,
    children INT,
    babies INT,
    country TEXT,
    market_segment TEXT,
    distribution_channel TEXT,
    adr NUMERIC,
    total_nights INT,
    total_guests INT,
    revenue NUMERIC
);

--\copy hotel FROM 'C:\Users\Sahib Alizada\Desktop\SHB\Real Projects\6-\Python\hotel_cleaned_fixed.csv' DELIMITER ',' CSV HEADER;
select * from hotel

SELECT hotel, SUM(revenue) AS total_revenue
FROM hotel
GROUP BY hotel
ORDER BY total_revenue DESC;


SELECT market_segment,
       AVG(is_canceled::float) * 100 AS cancel_rate
FROM hotel
GROUP BY market_segment
ORDER BY cancel_rate DESC;

SELECT country,
       AVG(is_canceled::float) * 100 AS cancel_rate
FROM hotel
GROUP BY country
HAVING COUNT(*) > 200
ORDER BY cancel_rate DESC
LIMIT 10;


SELECT
    CASE
        WHEN lead_time < 30 THEN '0-30 days'
        WHEN lead_time < 90 THEN '30-90 days'
        ELSE '90+ days'
    END AS lead_group,
    AVG(is_canceled::float) * 100 AS cancel_rate
FROM hotel
GROUP BY lead_group;


SELECT arrival_date_month,
       SUM(revenue) AS monthly_revenue
FROM hotel
GROUP BY arrival_date_month
ORDER BY monthly_revenue DESC;


