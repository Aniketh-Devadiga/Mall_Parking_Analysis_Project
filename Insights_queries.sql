Insight 1 — Most occupied parking zone
SELECT pz.zone_name As Zones,
COUNT(*) AS Total_vehicles
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
JOIN parking_slots ps ON pl.slot_id=ps.slot_id
JOIN parking_zones pz ON ps.zone_id=pz.zone_id
GROUP BY pz.zone_name
ORDER BY Total_vehicles DESC;

Insight 2 — Revenue generated per zone
SELECT pz.zone_name AS Zones,
SUM(charge) AS Total_revenue
FROM parking_logs pl
JOIN parking_slots ps ON pl.slot_id=ps.slot_id
JOIN parking_zones pz ON ps.zone_id=pz.zone_id
GROUP BY pz.zone_name
ORDER BY Total_revenue DESC;

Insight 3 — Peak traffic hours
SELECT HOUR(entry_time) AS Hour_of_day,
COUNT(*) AS Total_vehicles
FROM parking_logs
GROUP BY Hour_of_day
ORDER BY Total_vehicles DESC
LIMIT 5;

Insight 4 — Vehicle type with highest total revenue
SELECT v.vehicle_type,
SUM(charge) AS Total_revenue
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
GROUP BY v.vehicle_type
ORDER BY Total_revenue DESC

Insight 5 — Average Parking Duration per Vehicle Type (In Minutes)
SELECT v.vehicle_type,
AVG(TIMESTAMPDIFF(MINUTE,pl.entry_time,pl.exit_time)) AS Avg_parking_minutes
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
GROUP BY v.vehicle_type
ORDER BY Avg_parking_minutes DESC;

Insight 6 — Detect vehicles that parked multiple times on the same day (repeat visitors).
SELECT 
    v.vehicle_number,
    DATE(pl.entry_time) AS visit_day,
    COUNT(*) AS visits
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id = v.vehicle_id
GROUP BY v.vehicle_number, visit_day
HAVING visits > 1;

Insight 7 — Hourly parking charges trend (Revenue by hour)
SELECT HOUR(entry_time) AS Hour_of_day, SUM(charge) AS Total_Revenue
FROM parking_logs
GROUP BY Hour_of_day
ORDER BY Hour_of_day;

Insight 8 — Daily Revenue Trend
SELECT DATE(entry_time) AS Day, SUM(charge) AS Total_Revenue
FROM parking_logs
GROUP BY Day
ORDER BY Day;

Insight 9 — Most frequently parked vehicle
SELECT v.vehicle_number, COUNT(*) AS Total_visits
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
GROUP BY v.vehicle_number
ORDER BY Total_visits DESC
LIMIT 5;

Insight 10 — Highest spending customers (lifetime vehicle spending)
SELECT 
    v.vehicle_number,
    v.vehicle_type,
    SUM(pl.charge) AS total_spent
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id = v.vehicle_id
GROUP BY v.vehicle_id
ORDER BY total_spent DESC
LIMIT 5;