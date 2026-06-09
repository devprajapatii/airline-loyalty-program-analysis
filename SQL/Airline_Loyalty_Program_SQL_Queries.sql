-- Table Creation Query

CREATE TABLE customer_loyalty_history (
    loyalty_number BIGINT PRIMARY KEY,
    country VARCHAR(50),
    province VARCHAR(100),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    gender VARCHAR(20),
    education VARCHAR(50),
    salary NUMERIC,
    marital_status VARCHAR(50),
    loyalty_card VARCHAR(50),
    clv NUMERIC,
    enrollment_type VARCHAR(50),
    enrollment_year INT,
    enrollment_month INT,
    cancellation_year INT,
    cancellation_month INT
);


CREATE TABLE customer_flight_activity (
    loyalty_number BIGINT,
    year INT,
    month INT,
    flights_booked INT,
    flights_with_companions INT,
    total_flights INT,
    distance NUMERIC,
    points_accumulated NUMERIC,
    points_redeemed NUMERIC,
    dollar_cost_points_redeemed NUMERIC
);




-- Membership Analysis

-- Total Members
SELECT COUNT(*) AS total_members
FROM customer_loyalty_history;


-- Active vs Cancelled
SELECT
    CASE
        WHEN cancellation_year IS NULL THEN 'Active'
        ELSE 'Cancelled'
    END AS member_status,
    COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY member_status;


-- Members by Loyalty Card
SELECT loyalty_card,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY loyalty_card
ORDER BY total_members DESC;


-- Top 5 Provinces
SELECT province,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY province
ORDER BY total_members DESC
LIMIT 5;


-- Members by Gender
SELECT gender,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY gender;


-- Members by Education
SELECT education,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY education
ORDER BY total_members DESC;


-- Members by Marital Status
SELECT marital_status,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY marital_status
ORDER BY total_members DESC;


-- Average Salary by Loyalty Card
SELECT loyalty_card,
       ROUND(AVG(salary),2) AS avg_salary
FROM customer_loyalty_history
GROUP BY loyalty_card;


-- Average CLV by Loyalty Card
SELECT loyalty_card,
       ROUND(AVG(clv),2) AS avg_clv
FROM customer_loyalty_history
GROUP BY loyalty_card;


-- Enrollment Trend
SELECT enrollment_year,
       COUNT(*) AS members
FROM customer_loyalty_history
GROUP BY enrollment_year
ORDER BY enrollment_year;


-- Enrollment Type Distribution
SELECT enrollment_type,
       COUNT(*) AS members
FROM customer_loyalty_history
GROUP BY enrollment_type;



-- Flight Activity Queries

-- Total Flights
SELECT SUM(total_flights) AS total_flights
FROM customer_flight_activity;


-- Total Distance
SELECT SUM(distance) AS total_distance
FROM customer_flight_activity;


-- Flights by Month
SELECT month,
       SUM(total_flights) AS total_flights
FROM customer_flight_activity
GROUP BY month
ORDER BY month;


-- Distance by Month
SELECT month,
       SUM(distance) AS total_distance
FROM customer_flight_activity
GROUP BY month
ORDER BY month;


-- Average Distance by Loyalty Card
SELECT
    clh.loyalty_card,
    ROUND(AVG(cfa.distance),2) AS avg_distance
FROM customer_flight_activity cfa
JOIN customer_loyalty_history clh
ON cfa.loyalty_number = clh.loyalty_number
GROUP BY clh.loyalty_card;


-- Total Flights by Loyalty Card
SELECT
    clh.loyalty_card,
	SUM(cfa.total_flights) AS total_flights
FROM customer_flight_activity cfa
JOIN customer_loyalty_history clh
ON cfa.loyalty_number = clh.loyalty_number
GROUP BY clh.loyalty_card;



-- Points Analysis Queries

-- Total Points Accumulated
SELECT SUM(points_accumulated)
FROM customer_flight_activity;


-- Total Points Redeemed
SELECT SUM(points_redeemed)
FROM customer_flight_activity;


-- Points Balance
SELECT
	SUM(points_accumulated) - SUM(points_redeemed) AS points_balance
FROM customer_flight_activity;


-- Points Redeemed by Province
SELECT
    clh.province,
    SUM(cfa.points_redeemed) AS redeemed_points
FROM customer_flight_activity cfa
JOIN customer_loyalty_history clh
ON cfa.loyalty_number = clh.loyalty_number
GROUP BY clh.province
ORDER BY redeemed_points DESC;


-- Top Cities by CLV
SELECT city,
       ROUND(AVG(clv),2) AS avg_clv
FROM customer_loyalty_history
GROUP BY city
ORDER BY avg_clv DESC
LIMIT 10;



-- Views

-- Member Status Summary
CREATE VIEW member_status_summary AS
SELECT
    CASE
        WHEN cancellation_year IS NULL THEN 'Active'
        ELSE 'Cancelled'
    END AS member_status,
    COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY member_status;


-- Loyalty Card Membership Summary
CREATE VIEW loyalty_card_membership_summary AS
SELECT loyalty_card,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY loyalty_card;


-- Province Membership Summary
CREATE VIEW province_membership_summary AS
SELECT province,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY province;


-- Average CLV by Loyalty Card
CREATE VIEW avg_clv_by_loyalty_card AS
SELECT loyalty_card,
       ROUND(AVG(clv),2) AS avg_clv
FROM customer_loyalty_history
GROUP BY loyalty_card;


-- Average Salary by Loyalty Card
CREATE VIEW avg_salary_by_loyalty_card AS
SELECT loyalty_card,
       ROUND(AVG(salary),2) AS avg_salary
FROM customer_loyalty_history
GROUP BY loyalty_card;


-- Flight Activity Summary
CREATE VIEW flight_activity_summary AS
SELECT
    SUM(total_flights) AS total_flights,
    SUM(distance) AS total_distance,
    SUM(points_accumulated) AS total_points_accumulated,
    SUM(points_redeemed) AS total_points_redeemed
FROM customer_flight_activity;


-- Points Redeemed by Province
CREATE VIEW points_redeemed_by_province AS
SELECT
    clh.province,
    SUM(cfa.points_redeemed) AS redeemed_points
FROM customer_flight_activity cfa
JOIN customer_loyalty_history clh
ON cfa.loyalty_number = clh.loyalty_number
GROUP BY clh.province;


-- Member Enrollment Trend
CREATE VIEW member_enrollment_trend AS
SELECT enrollment_year,
       COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY enrollment_year;


-- Customer Demographics Summary
CREATE VIEW customer_demographics_summary AS
SELECT
    gender,
    education,
    marital_status,
    COUNT(*) AS total_members
FROM customer_loyalty_history
GROUP BY gender, education, marital_status;


-- Loyalty Card Performance Summary
CREATE VIEW loyalty_card_performance_summary AS
SELECT
    clh.loyalty_card,
    COUNT(DISTINCT clh.loyalty_number) AS members,
    ROUND(AVG(clh.clv),2) AS avg_clv,
    ROUND(AVG(clh.salary),2) AS avg_salary,
    SUM(cfa.total_flights) AS total_flights,
    SUM(cfa.points_accumulated) AS total_points
FROM customer_loyalty_history clh
JOIN customer_flight_activity cfa
ON clh.loyalty_number = cfa.loyalty_number
GROUP BY clh.loyalty_card;