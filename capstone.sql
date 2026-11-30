SELECT *
FROM deliveries
LIMIT 10;

--Check total number of records
SELECT COUNT(*) AS total_deliveries
FROM deliveries;

--Select important columns
SELECT
    City,
    Weather_conditions,
    Road_traffic_density,
    Type_of_vehicle,
    "Time_taken (min)"
FROM deliveries
LIMIT 20;

--Find deliveries taking more than 40 minutes

PRAGMA table_info(deliveries);

SELECT *
FROM deliveries
LIMIT 5;

ALTER TABLE deliveries RENAME COLUMN c1 TO ID;
ALTER TABLE deliveries RENAME COLUMN c2 TO Delivery_person_ID;
ALTER TABLE deliveries RENAME COLUMN c3 TO Delivery_person_Age;
ALTER TABLE deliveries RENAME COLUMN c4 TO Delivery_person_Ratings;
ALTER TABLE deliveries RENAME COLUMN c5 TO Restaurant_latitude;
ALTER TABLE deliveries RENAME COLUMN c6 TO Restaurant_longitude;
ALTER TABLE deliveries RENAME COLUMN c7 TO Delivery_location_latitude;
ALTER TABLE deliveries RENAME COLUMN c8 TO Delivery_location_longitude;
ALTER TABLE deliveries RENAME COLUMN c9 TO Order_Date;
ALTER TABLE deliveries RENAME COLUMN c10 TO Time_Orderd;
ALTER TABLE deliveries RENAME COLUMN c11 TO Time_Order_picked;
ALTER TABLE deliveries RENAME COLUMN c12 TO Weather_conditions;
ALTER TABLE deliveries RENAME COLUMN c13 TO Road_traffic_density;
ALTER TABLE deliveries RENAME COLUMN c14 TO Vehicle_condition;
ALTER TABLE deliveries RENAME COLUMN c15 TO Type_of_order;
ALTER TABLE deliveries RENAME COLUMN c16 TO Type_of_vehicle;
ALTER TABLE deliveries RENAME COLUMN c17 TO multiple_deliveries;
ALTER TABLE deliveries RENAME COLUMN c18 TO Festival;
ALTER TABLE deliveries RENAME COLUMN c19 TO City;
ALTER TABLE deliveries RENAME COLUMN c20 TO delivery_time;

DELETE FROM deliveries
WHERE City = 'City'
AND delivery_time = 'Time_taken (min)';

PRAGMA table_info(deliveries);

SELECT *
FROM deliveries
LIMIT 5;


--Display the dataset
SELECT *
FROM deliveries
LIMIT 10;

--Count total deliveries
SELECT
    COUNT(*) AS Total_Deliveries
FROM deliveries;

--Check the number of columns
PRAGMA table_info(deliveries);

--Check unique cities
SELECT DISTINCT City
FROM deliveries;

--Average delivery time
SELECT
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries;

--Minimum and maximum delivery time
SELECT
    MIN(CAST(delivery_time AS REAL)) AS Minimum_Time,
    MAX(CAST(delivery_time AS REAL)) AS Maximum_Time
FROM deliveries;

--Find deliveries taking more than 40 minutes
SELECT
    City,
    Road_traffic_density,
    Weather_conditions,
    delivery_time
FROM deliveries
WHERE CAST(delivery_time AS REAL) > 40
ORDER BY CAST(delivery_time AS REAL) DESC;

--GROUP BY and aggregate analysis
--Average delivery time by traffic density
SELECT
    Road_traffic_density,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries
GROUP BY Road_traffic_density
ORDER BY Average_Delivery_Time DESC;

--Average delivery time by weather conditions
SELECT
    Weather_conditions,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries
GROUP BY Weather_conditions
ORDER BY Average_Delivery_Time DESC;

--City-wise delivery analysis
SELECT
    City,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time,
    MIN(CAST(delivery_time AS REAL)) AS Minimum_Time,
    MAX(CAST(delivery_time AS REAL)) AS Maximum_Time
FROM deliveries
GROUP BY City
ORDER BY Average_Delivery_Time DESC;

--Delivery time by vehicle type
SELECT
    Type_of_vehicle,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries
GROUP BY Type_of_vehicle
ORDER BY Average_Delivery_Time DESC;

--Delivery time by number of multiple deliveries
SELECT
    multiple_deliveries,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries
GROUP BY multiple_deliveries
ORDER BY multiple_deliveries;

--Festival impact on delivery time
SELECT
    Festival,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2) AS Average_Delivery_Time
FROM deliveries
GROUP BY Festival
ORDER BY Average_Delivery_Time DESC;

--SQL JOIN operations
--Create city table
CREATE TABLE IF NOT EXISTS dim_city AS
SELECT DISTINCT City
FROM deliveries;

--Create traffic table
CREATE TABLE IF NOT EXISTS dim_traffic AS
SELECT DISTINCT Road_traffic_density
FROM deliveries;

--Create weather table
CREATE TABLE IF NOT EXISTS dim_weather AS
SELECT DISTINCT Weather_conditions
FROM deliveries;

--Create delivery analysis table
CREATE TABLE IF NOT EXISTS delivery_analysis AS
SELECT
    rowid AS delivery_id,
    City,
    Road_traffic_density,
    Weather_conditions,
    Type_of_vehicle,
    Type_of_order,
    multiple_deliveries,
    CAST(delivery_time AS REAL) AS delivery_time
FROM deliveries;

--JOIN delivery and city tables
SELECT
    d.delivery_id,
    c.City,
    d.delivery_time
FROM delivery_analysis d
INNER JOIN dim_city c
    ON d.City = c.City
LIMIT 20;

--JOIN traffic and weather tables
SELECT
    d.delivery_id,
    d.City,
    t.Road_traffic_density,
    w.Weather_conditions,
    d.delivery_time
FROM delivery_analysis d
INNER JOIN dim_traffic t
    ON d.Road_traffic_density = t.Road_traffic_density
INNER JOIN dim_weather w
    ON d.Weather_conditions = w.Weather_conditions
LIMIT 20;

--Combined operational analysis
SELECT
    t.Road_traffic_density,
    w.Weather_conditions,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(d.delivery_time), 2)
        AS Average_Delivery_Time
FROM delivery_analysis d
INNER JOIN dim_traffic t
    ON d.Road_traffic_density = t.Road_traffic_density
INNER JOIN dim_weather w
    ON d.Weather_conditions = w.Weather_conditions
GROUP BY
    t.Road_traffic_density,
    w.Weather_conditions
ORDER BY Average_Delivery_Time DESC;

--Impact of vehicle condition
SELECT
    Vehicle_condition,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time
FROM deliveries
GROUP BY Vehicle_condition
ORDER BY Vehicle_condition;

--Impact of delivery-person ratings
SELECT
    CASE
        WHEN CAST(Delivery_person_Ratings AS REAL) < 3
            THEN 'Low Rating'
        WHEN CAST(Delivery_person_Ratings AS REAL) < 4
            THEN 'Medium Rating'
        ELSE 'High Rating'
    END AS Rating_Category,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time
FROM deliveries
WHERE CAST(Delivery_person_Ratings AS REAL) IS NOT NULL
GROUP BY Rating_Category
ORDER BY Average_Delivery_Time DESC;

--Impact of order type
SELECT
    Type_of_order,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time
FROM deliveries
GROUP BY Type_of_order
ORDER BY Average_Delivery_Time DESC;

--Identify high-delay traffic and weather combinations
SELECT
    Road_traffic_density,
    Weather_conditions,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time
FROM deliveries
GROUP BY
    Road_traffic_density,
    Weather_conditions
HAVING COUNT(*) >= 50
ORDER BY Average_Delivery_Time DESC;

--Check delivery-time data quality
SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN delivery_time IS NULL
              OR TRIM(delivery_time) = ''
              OR CAST(delivery_time AS REAL) <= 0
            THEN 1
            ELSE 0
        END
    ) AS Invalid_Delivery_Times
FROM deliveries;

--Compare delivery counts by city
SELECT
    City,
    COUNT(*) AS Total_Deliveries
FROM deliveries
GROUP BY City
ORDER BY Total_Deliveries DESC;

--Identify the top 10 slowest delivery records
SELECT
    ID,
    City,
    Road_traffic_density,
    Weather_conditions,
    Type_of_vehicle,
    delivery_time
FROM deliveries
ORDER BY CAST(delivery_time AS REAL) DESC
LIMIT 10;

--Delivery time distribution
SELECT
    CASE
        WHEN CAST(delivery_time AS REAL) <= 20 THEN '0-20 Minutes'
        WHEN CAST(delivery_time AS REAL) <= 30 THEN '21-30 Minutes'
        WHEN CAST(delivery_time AS REAL) <= 40 THEN '31-40 Minutes'
        ELSE 'Above 40 Minutes'
    END AS Time_Category,
    COUNT(*) AS Total_Deliveries,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM deliveries),
        2
    ) AS Percentage
FROM deliveries
GROUP BY Time_Category
ORDER BY MIN(CAST(delivery_time AS REAL));

--Final combined operational report
SELECT
    Road_traffic_density,
    Weather_conditions,
    Type_of_vehicle,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time,
    ROUND(MIN(CAST(delivery_time AS REAL)), 2)
        AS Minimum_Delivery_Time,
    ROUND(MAX(CAST(delivery_time AS REAL)), 2)
        AS Maximum_Delivery_Time
FROM deliveries
GROUP BY
    Road_traffic_density,
    Weather_conditions,
    Type_of_vehicle
HAVING COUNT(*) >= 30
ORDER BY Average_Delivery_Time DESC;



SELECT
    Road_traffic_density,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(CAST(delivery_time AS REAL)), 2)
        AS Average_Delivery_Time,
    MIN(CAST(delivery_time AS REAL))
        AS Minimum_Delivery_Time,
    MAX(CAST(delivery_time AS REAL))
        AS Maximum_Delivery_Time
FROM deliveries
GROUP BY Road_traffic_density
ORDER BY Average_Delivery_Time DESC;

