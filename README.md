# 🅿️ Mall Parking Analysis – SQL + Power BI Dashboard

## 📌 Project Objective  
Analyze **mall parking data** using **SQL (MySQL)** and **Power BI** to identify:
- Parking trends (time/day/zone)
- Most used zones & peak hours  
- Total revenue & payments tracking  
- EV vehicle demand  
- Detailed parking history (drill-through)

This helps mall management improve **efficiency and planning** using **data-driven decisions**.

---

## 📂 Project Structure  
```markdown
Mall_Parking_Analysis_Project/
│
├── dataset/
│   ├── parking_logs_raw.csv
│   ├── parking_logs_cleaned.csv
│   ├── parking_slots.csv
│   ├── parking_zones.csv
│   ├── vehicles.csv
│   ├── payments_raw.csv
│   ├── payments_cleaned.csv
│
├── sql_queries/
│   ├── create_tables.sql
│   ├── easy_queries.sql
│   ├── insights_queries.sql
│
├── powerbi_dashboard/
│   ├── Mall_Parking_Dashboard.pbix
│
└── images/
    ├── final_overview_dashboard.png
    ├── detailed_parking_page.png
```

---

📈 🧾 FINAL OVERVIEW DASHBOARD – MAIN PAGE

✔ KPI Cards:

- Total Vehicles Parked  
- Total Revenue Collected  
- Average Parking Duration (Minutes)  
- EV Vehicles Count  
- Peak Hours KPI

✔ Visuals Included:

- Parking Trend by Hour (Line Chart)  
- Parking Trend by Day (Bar Chart)  
- Vehicle Type Distribution (Pie/Bar)  
- Slicers: Zone, Vehicle Type  
- Top 10 Frequent Vehicles (Table)

🖼 Screenshot:  
images/final_overview_dashboard.png

---

📄 🔍 DETAILED PARKING PAGE (Drill Through Page)

Shows full parking history of one selected vehicle:

Column | Meaning
---|---
log_id | Unique visit ID (each entry = new parking event)
vehicle_number | Vehicle number plate
vehicle_type | Car/Bike/SUV/EV
entry_time | When vehicle entered parking
exit_time | When vehicle exited
parking_duration | Stay time (minutes)
zone_name | Parking zone used
charge | Amount billed for parking

📌 DAX Used for Parking Duration:

Parking_Duration = DATEDIFF(parking_logs_25000[entry_time], parking_logs_25000[exit_time], MINUTE)

🖼 Screenshot:  
images/detailed_parking_page.png

---

🔎 How Drill-Through Works

- Right-click on any vehicle number in dashboard  
- Click “Drill Through → Detailed Page”  
- See its full history automatically

---

🧰 Tools Used
- SQL Workbench — Data storage & querying  
- Power BI — Dashboard visualization  
- Excel — CSV validation  
- GitHub — Project documentation

---

🚀 Future Enhancements
- Parking prediction (Machine Learning)  
- Real-time automatic dashboard refresh  
- Streamlit / Flask application  
- Vehicle-wise revenue forecasting