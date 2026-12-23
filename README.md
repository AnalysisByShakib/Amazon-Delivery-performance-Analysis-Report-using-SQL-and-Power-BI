# Amazon Delivery performance Analysis Report using SQL & Power-BI
A dynamic and interactive Power BI report built using SQL and Power BI to analyze delivery performance, and generate actionable insights for data-driven decision making.

## Business Problem
The amazon delivery logistic management want to analyze delivery operations to evaluate delivery performance, delivery agent efficiency and the impact of weather traffic and location conditions.

key Analysis Questions:
1. Delivery Performance Analysis
- What is the total number of orders?
- what is the average delivery time?
- What percentage of deliveries are completed on time?
- How many deliveries are delayed?
- How many deliveriese are on time or delayed by category?
- Which vehicle has the highest delivery?
- Which time of day  has the highest delivery volume? (Hour)
- Which time of day has the longest delivery time?
- How does delivery time change by order date? (Day)
  
2. Delivery Agent Analysis
- What is the average rating of delivery agents?
- Which Age delivery agents have the highest ratings?
- What is the Average Agent Rating by Area?
- Does agent age show any relationship with delivery time?
- Which Agent Age Group perform best in traffic?
- Which Age delivery agents handle the most orders?

3. Weather and Traffic Analysis
- Which vehicle types have the longest delivery times during different traffic conditions?
- Which traffic conditions are associated with longer delivery times?
- What is the average delivery time under different weather conditions?
- Which vehicle types perform best under different weather conditions?
- How does delivery delay percentage vary across different areas under Jam traffic?

4. Location Based Delivery Analysis
- Which areas have the highest number of deliveries?
- Which areas have the longest average delivery time?
- How does delivery performance differ between urban and other areas?
- Which vehicle type performs best in different areas by Delivery time?
- How does delivery performance differ in traffic and area?

## Project Objective
The purpose of this project is to analyze Amazon delivery data to evaluate delivery performance efficiency, identify factors contributing to delivery delays, analyze delivery agent, weather, traffic, and location-based performance, and discover opportunities to improve delivery performance and customer satisfaction.

## 🛠️ Teck Stack
- 🗄️ SQL Server —Data Cleaning, Data querying, aggregation, and analysis
- 📊 Power Bi —Dashboard Creation
- 📉 Excel Charts & Visualizations  — Data Visualization and KPI Reporting
- 🎯 KPIs & Interactive Dashboard

## Data Source 
The Hospital emergency room data csv dataset used in the dashboard contains 9216 rows and 12 columns these columns are:

Patient Id, Patient Admission Date,	Patient First Inital,	Patient Last Name,	Patient Gender,	Patient Age,	Patient Race,	Department Referral,	Patient Admission Flag,	Patient Satisfaction Score,	Patient Waittime,	Patient Admission Flag

The dataset used in this project was sourced from a publicly available YouTube tutorial and is used for educational and portfolio purposes. It contains  Hospital emergency room information, which was analyzed using Microsoft Excel to identify patient experience and satisfaction, generate key business insights.


## Key Features & Insights
📌  KPIs
- Total Order= 43739
- Average Delivery Time = 124.9
- On Time Delivery Percentage = 10.8%
- Delayed Order = 39.01k
- Average Agent Rating = 4.63


🔍 Key Insights
# Dashboard 1
- The hospital handled 9216 patients of 4612 were admitted resulting in a display admission rate of 50%  this indicates the patient admission represents a substancial part of the hospital workload.
- The highest number of patient admissions occurs at 11 PM (436 patients), while the lowest number of admissions occurs at 10 AM (349 patients).
- The admission rise from 431 in february to 988 in april then the admission reach value of 1024 in august before declining to 464 in november.
- General practice account for 1840 patients while orthopedic accounts for 995 however the largest category is None, with 5400 patients and renal 86 only.
- Patients in the 0-15 min waiting time group have the highest satisfaction score of 5.3 , patients waiting time 16-30 min and 31-45 min have lower displayed score of 4.9 however 40-60 min group has a score of 5.0 slightly higher than the two middle group. therefor the relationship is not perfectly linear but shorter wait time associate with the higher patient satisfaction.
- The 60-79 age group has the lowest satisfaction score of 4.8, age group 0-59 have satisfaction score 5.0 to 5.1.
  
# Dashboard 2
- Renal has the lowest waiting time at 34.7 min , Neurology has the highest waiting time at 36.8 min ,followed by Physiotherapy at 36.6 min.
- Renal has the highest admission rate at 53.5% while general practice has the lowest at 48.2%
- Gastroenterology has the highest satisfaction score at 5.8 while renal has the lowest at 4.6 and neurology has 5.3 highlighting an opportunity to investigate differences in patients satisfaction.

# Hospital recommendation


## Screenshots


## Business Impact
