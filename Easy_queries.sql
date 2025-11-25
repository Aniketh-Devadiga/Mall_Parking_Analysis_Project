1 — View first 20 rows
SELECT * FROM parking_logs limit 20;

2 — Total number of parking records
SELECT COUNT(*) AS TOTAL_RECORDS FROM parking_logs;

3 — Distinct vehicle types
SELECT DISTINCT vehicle_type FROM vehicles;

4 — Count number of cars
SELECT COUNT(*) AS TOTAL_CARS FROM vehicles WHERE vehicle_type = 'car';

5 — Fetch all EV vehicles that parked in Zone A
SELECT pl.*
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
JOIN parking_slots ps ON pl.slot_id=ps.slot_id
JOIN parking_zones pz ON ps.zone_id=pz.zone_id
WHERE v.vehicle_type ='ev'
AND pz.zone_name='Zone A';

6 — Retrieve all vehicles that stayed more than 3 hours in the mall parking.
SELECT pl.*, 
TIMESTAMPDIFF(HOUR, pl.entry_time, pl.exit_time) AS hours_stayed
FROM parking_logs pl
WHERE TIMESTAMPDIFF(HOUR, pl.entry_time, pl.exit_time) > 3;

7 — Get the top 10 logs with the highest parking charge.
SELECT * FROM parking_logs ORDER BY charge DESC LIMIT 10;

8 — Count how many vehicles parked on each day.
SELECT DATE(entry_time) AS day,
COUNT(*) AS total_vehicles
FROM parking_logs
GROUP BY day
ORDER BY day;

9 — Count Total Ev Vehicles.
SELECT COUNT(*) AS Total_Ev FROM vehicles 
WHERE vehicle_type='ev';

10 — Which zone has the most parking logs.
SELECT pz.zone_name AS ZONES,
COUNT(*) AS Total_parkings
FROM parking_logs pl
JOIN parking_slots ps ON pl.slot_id=ps.slot_id
JOIN parking_zones pz ON ps.zone_id=pz.zone_id
GROUP BY pz.zone_name
ORDER BY Total_parkings DESC;

11 — Average Parking Duration per Vehicle Type (In Minutes)
SELECT v.vehicle_type,
AVG(TIMESTAMPDIFF(MINUTE,pl.entry_time,pl.exit_time)) AS Parking_duration
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id=v.vehicle_id
GROUP BY v.vehicle_type
ORDER BY Parking_duration DESC;

12 — Hourly Traffic Pattern (Vehicles per Hour)
SELECT HOUR(entry_time) AS Traffic_hour,
COUNT(*) AS Total_vehicles
FROM parking_logs pl
GROUP BY Traffic_hour 
ORDER BY Traffic_hour;

13 — Find total parking duration (in hours) for each vehicle using a window function.
SELECT 
    pl.vehicle_id,
    v.vehicle_type,
    v.vehicle_number,
    TIMESTAMPDIFF(HOUR, pl.entry_time, pl.exit_time) AS hours_each_visit,
    SUM(TIMESTAMPDIFF(HOUR, pl.entry_time, pl.exit_time)) 
    OVER (PARTITION BY pl.vehicle_id) AS total_hours
FROM parking_logs pl
JOIN vehicles v ON pl.vehicle_id = v.vehicle_id;

14 — Identify the busiest day in the entire dataset (highest vehicle count).
SELECT DATE(entry_time) As Busy_day,
COUNT(*) AS Vehicle_Count
FROM parking_logs
GROUP BY Busy_day
ORDER BY Highest_Count DESC;

15 — Find total payments received by hour of the day.
SELECT 
    HOUR(payment_time) AS payment_hour,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_hour
ORDER BY payment_hour;