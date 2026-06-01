/* =========================================================
   OLA RIDE BOOKING DATA ANALYSIS - CONSOLIDATED VERSION
   ========================================================= */

-- 1. DATABASE & ENVIRONMENT SETUP

CREATE DATABASE IF NOT EXISTS ola;
USE ola;
SET SQL_SAFE_UPDATES = 0;

/* =========================================================
   STAGE 1: SCHEMA OPTIMIZATION & CLEANING
   (Cleaning noise and enforcing data types in one go)
   ========================================================= */

-- 1. Scrub numeric/date columns of 'NA', spaces, and non-numeric noise

UPDATE bookings
SET 
    Date = CASE 
        WHEN Date LIKE '____-__-__%' THEN Date 
        ELSE NULL END,
    Ride_Distance = CASE WHEN TRIM(Ride_Distance) REGEXP '^[0-9.]+$' THEN TRIM(Ride_Distance) ELSE NULL END,
    Booking_Value = CASE WHEN TRIM(Booking_Value) REGEXP '^[0-9.]+$' THEN TRIM(Booking_Value) ELSE NULL END,
    Customer_Rating = CASE WHEN TRIM(Customer_Rating) REGEXP '^[0-9.]+$' THEN TRIM(Customer_Rating) ELSE NULL END,
    Driver_Ratings = CASE WHEN TRIM(Driver_Ratings) REGEXP '^[0-9.]+$' THEN TRIM(Driver_Ratings) ELSE NULL END,
    V_TAT = CASE WHEN TRIM(V_TAT) REGEXP '^[0-9]+$' THEN TRIM(V_TAT) ELSE NULL END,
    C_TAT = CASE WHEN TRIM(C_TAT) REGEXP '^[0-9]+$' THEN TRIM(C_TAT) ELSE NULL END;

-- 2. Modify columns to professional data types

ALTER TABLE bookings 
    MODIFY COLUMN Date DATETIME,
    MODIFY COLUMN Ride_Distance DECIMAL(10,2),
    MODIFY COLUMN Booking_Value DECIMAL(10,2),
    MODIFY COLUMN Customer_Rating DECIMAL(3,2),
    MODIFY COLUMN Driver_Ratings DECIMAL(3,2),
    MODIFY COLUMN V_TAT INT,
    MODIFY COLUMN C_TAT INT;

SET SQL_SAFE_UPDATES = 1;

/* =========================================================
   STAGE 2: BUSINESS PROBLEM SOLVING (16 KEY QUERIES)
   ========================================================= */

-- Q1: What is the overall success rate of ride bookings? 
-- (Business Impact: Measures platform reliability)

SELECT 
    ROUND(COUNT(CASE WHEN Booking_Status = 'Success' THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0), 2) AS success_rate_pct
FROM bookings;


-- Q2: Which vehicle types generate the most revenue?
-- (Business Impact: Helps in fleet expansion planning)

SELECT Vehicle_Type, SUM(Booking_Value) as total_revenue
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Vehicle_Type
ORDER BY total_revenue DESC;


-- Q3: Who are our top 5 most loyal customers by ride frequency?

SELECT Distinct(Customer_Id), COUNT(*) AS total_rides
FROM bookings
GROUP BY Customer_Id
ORDER BY total_rides DESC LIMIT 5;


-- Q4: What are the main reasons for rides being marked as 'Incomplete'?

SELECT Incomplete_Rides_Reason, COUNT(*) AS total_cases
FROM bookings
WHERE Incomplete_Rides = 'Yes'
GROUP BY Incomplete_Rides_Reason
ORDER BY total_cases DESC;

-- Q5: Which vehicle type provides the best customer experience based on ratings?

SELECT Vehicle_Type, ROUND(AVG(Customer_Rating), 2) AS avg_rating
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Vehicle_Type
ORDER BY avg_rating DESC;


-- Q6: At what time of day does the platform experience the highest demand?

SELECT HOUR(Date) AS booking_hour, COUNT(*) AS total_rides
FROM bookings
GROUP BY booking_hour
ORDER BY total_rides DESC;

-- Q7: What is the revenue share percentage for each payment method?

SELECT Payment_Method,
    ROUND(SUM(Booking_Value) * 100.0 / (SELECT SUM(Booking_Value) FROM bookings WHERE Booking_Status = 'Success'), 2) AS share_pct
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Payment_Method;

-- Q8: What are the top 10 most profitable routes (Pickup to Dropoff)?

SELECT Pickup_Location, Drop_Location, SUM(Booking_Value) AS route_revenue
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Pickup_Location, Drop_Location
ORDER BY route_revenue DESC LIMIT 10;

-- Q9: How can we segment our customers into Silver, Gold, and Platinum tiers?

SELECT Customer_Id,
    CASE 
        WHEN SUM(Booking_Value) > 5000 THEN 'Platinum'
        WHEN SUM(Booking_Value) BETWEEN 2000 AND 5000 THEN 'Gold'
        ELSE 'Silver'
    END AS customer_tier
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Customer_Id;

-- Q10: Is there a significant difference between Customer and Driver cancellations?

SELECT Vehicle_Type,
    SUM(CASE WHEN Booking_Status = 'Canceled by Customer' THEN 1 ELSE 0 END) AS cust_cxl,
    SUM(CASE WHEN Booking_Status = 'Canceled by Driver' THEN 1 ELSE 0 END) AS driver_cxl
FROM bookings
GROUP BY Vehicle_Type;

-- Q11: Within each location, what are the top 3 vehicle types by revenue?

WITH LocRank AS (
    SELECT Pickup_Location, Vehicle_Type, SUM(Booking_Value) as rev,
    DENSE_RANK() OVER(PARTITION BY Pickup_Location ORDER BY SUM(Booking_Value) DESC) as rnk
    FROM bookings WHERE Booking_Status = 'Success' GROUP BY 1, 2
)
SELECT * FROM LocRank WHERE rnk <= 3;


-- Q12: What is the average Turnaround Time (TAT) for drivers and customers per vehicle?

SELECT Vehicle_Type, AVG(V_TAT) as avg_v_tat, AVG(C_TAT) as avg_c_tat
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Vehicle_Type;


-- Q13: Which vehicle type has the highest conversion rate from booking to success?

SELECT Vehicle_Type,
    ROUND(SUM(CASE WHEN Booking_Status = 'Success' THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(*), 0), 2) AS conv_rate
FROM bookings
GROUP BY Vehicle_Type ORDER BY conv_rate DESC;

-- Q14: Efficiency Audit: Which vehicle types frequently exceed the average driver TAT?

SELECT Vehicle_Type, COUNT(*) AS delayed_pickups
FROM bookings
WHERE V_TAT > (SELECT AVG(V_TAT) FROM bookings)
AND Booking_Status = 'Success'
GROUP BY Vehicle_Type;

-- Q15:Customer Retention: What percentage of our customers are "One-Time" users?
-- (This shows a drop in loyalty or an acquisition-heavy model)

SELECT 
    ROUND(COUNT(CASE WHEN ride_count = 1 THEN 1 END) * 100.0 / COUNT(*), 2) AS one_time_user_pct
FROM (
    SELECT Customer_Id, COUNT(*) as ride_count 
    FROM bookings 
    GROUP BY Customer_Id
) AS UserStats;


-- Q16: Which specific factors contribute most to our 38% ride failure rate?

SELECT 
    Booking_Status,
    COUNT(*) AS total_instances,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bookings), 2) AS failure_contribution_pct
FROM bookings
WHERE Booking_Status != 'Success'
GROUP BY Booking_Status;

