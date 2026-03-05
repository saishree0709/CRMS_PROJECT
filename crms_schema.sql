CREATE DATABASE crms_db;
USE crms_db;

CREATE TABLE resources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    capacity INT,
    category VARCHAR(50)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50),
    res_name VARCHAR(100), -- specific resource
    event_name VARCHAR(150),
    venue VARCHAR(100),
    booking_date DATE,
    start_time TIME,
    end_time TIME
);

CREATE TABLE maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    res_name VARCHAR(100),
    issue_desc TEXT,
    status VARCHAR(20) DEFAULT 'Pending'
);
-- =============================================
-- SESSION 5: REPORTING & DASHBOARD QUERIES
-- =============================================

-- Task 3.1: Resource Booking Summary (Joins resources and bookings)
-- This helps display who booked what in the JSP table.
SELECT b.user_id, b.res_name, r.category, b.booking_date 
FROM bookings b
JOIN resources r ON b.res_name = r.name;

-- Task 3.2: Room Utilization Percentage
-- Calculates total minutes used per resource.
SELECT res_name, 
       SUM(TIMESTAMPDIFF(MINUTE, start_time, end_time)) AS total_minutes
FROM bookings
GROUP BY res_name;

-- Task 3.3 & 3.4: Maintenance Status with Null Handling
-- Replaces empty descriptions with a default string for the dashboard.
SELECT res_name, 
       IFNULL(issue_desc, 'No issues reported') AS issue_desc, 
       status 
FROM maintenance;
-- This replaces any empty issue descriptions with 'No Issues Reported'
SELECT res_name, COALESCE(issue_desc, 'No Issues Reported') as description, status 
FROM maintenance;