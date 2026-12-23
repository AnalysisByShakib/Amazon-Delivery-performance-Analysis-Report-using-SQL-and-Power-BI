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
- 🗄️ **SQL Server** – Data Cleaning, Data Extraction, Data Transformation & Data Analysis.
- 📊 **Power BI** – Data Visualization, Interactive Dashboards & Business Insights.
- 📈 **DAX** – Creating Measures & KPIs.
- 📁 **Microsoft Excel** – Data Inspection & Preliminary Analysis.

## Data Source 
The Amazon delivery csv dataset used in the dashboard contains 43739 rows and 16 columns these columns are:

Order_ID,	Agent_Age,	Agent_Rating,	Store_Latitude,	Store_Longitude,	Drop_Latitude,	Drop_Longitude,	Order_Date,	Order_Time,	Pickup_Time, Weather,	Traffic, Vehicle, Area, Delivery_Time,	Category.

The dataset used in this project was sourced from kaggle and is used for educational and portfolio purposes. It contains Amazon delivery  information, which was analyzed using SQL and visualized through Power BI. to evaluate Amazon's delivery performance and generate key business insights.


## Key Features & Insights
📌  KPIs
- Total Order= 43739
- Average Delivery Time = 124.9
- On Time Delivery Percentage = 10.8%
- Delayed Order = 39.01k
- Average Agent Rating = 4.6


## 🔍 Key Insights
## Delivery performance report page 1
- 89.2% deliveries are delayed.
- Grocery have 0 delayed delivery apart from this, all other categoriese are delayed including electronincs which has the 
highest delayed delivery  2720.
- Motorcycle has the highest delivery 25527 and van has the lowest delivery 3558 whereas bycycle has only 15 delivery.
- 21(9) o clock has the highest delivery 4663 and 0(12) o clock has lowest dlivery 429 and 91 delivery which have NULL 
order-hour
- 20(8) o clock has the highest average delivery time 148 minutes and 9 o clock in the morning has the lowest average 
delivery time
- Thursday and Tuesday have the (lowest) almost same 120 minutes delivery time and Wednesday has the highest
delivery time 131 minutes.
  
##  Delivery Agent Performance report page 2
- 41-50 Agent Age Group have the highest average customer rating of 6.00, 21-30 have 4.67 , 15-20 have 4.62 mid average 
- customer rating while 31-40 have the lowest average customer rating of 4.59.
- Delivery agents aged 21–30 handle the highest number of orders (21,725), followed by the 31–40 age group with 19,787
orders. Together, these two age groups account for the majority of delivery operations. In contrast, agents aged 41–50
handle only 53 orders, indicating very limited participation in delivery activities.
- All four areas have the almost same rating semi_urban = 4.49 , metropolitian = 4.62 , other = 4.66, urban = 4.66 there
is a minor diffrence 0.17 among them.
- Jam Traffic: The 15-20 age group perform best with an average delivery time of 129.50.
Low Trafic: The 15-20 age group perform best with n average delivery time of 87.88 minutes (closely followed by 21-30 age 
group at 90.24).
Medium Traffic: The 15-20 age group perform best with an average delivery time of 109.54 minutes.
Unknown Traffic: The age group 41-50 perform best with an average delivery time of 113.99 minutes.

## Weather and Traffic Analysis report page 3
- Motorcycles have the highest average delivery time in different weather conditions whereas scooters and vans have 
the lowest
- Jam Traffic is assosiated with longer Average delivery time by 147.78 minutes.
- Cloudy has the highest average delivery time by 138 minutes while sunny has the lowes by 103 minutes.
- All vehicles perform best in sunny weather with scooter performimg best average delivery time by 91 minutes.
- Jam traffic causes several delays regardless of the area, with over 84% deliveries delayed in every category and 91% in 
total orders.

## Location-Based Delivery Analysis report page 4
- The Metropolitian area has the highest number of deliveries by 32698 and the lowest by 152 in semi-urban.
- The semi-urban area has the highest average delivery time by 238 minutes and metropolitian area 129 minutes whereas 
the other area has lowest 104 minutes.
- Metropolitan areas record the highest number of delayed deliveries (29,724), significantly exceeding on-time deliveries,
indicating that delivery performance needs the most improvement in these areas.
- Scooter and van performs best in all areas.
- Jam traffic has the highest average delivery time in all area while low traffic has the lowest.

## Business Recommendation
- The amazon delivery logistic management should improve delivery performance across all product categories and investigate the root causes of frequent
delays in the affected categories. Additionally, it should optimize delivery operations during peak hours and on days 
with higher delay rates. Allocating more delivery partners during these periods could help reduce delivery delays and
improve overall customer satisfaction.

- The amazon delivery logistic management should prioritize delivery operations by assigning more delivery partners from 21-40 age group brcause they 
handle the majority of orders and perform well and also they should monitor ccustomer ratings to maintain consistent 
quality and improve overall delivery performance. 

- The amazon delivery logistic management should prioritize scooters and vans for deliveries, especially in sunny or favourable weather conditions and 
implement a dynamic delivery management system that adjust vehicle allocation and delivery shedules based on traffic and 
weather condition also during jam traffic the company should allocate additional delivery resources, provide realistic
delivery time estimates, and optimize delivery routes to reduce delays.

- The amazon delivery logistic management should prioritize improving delivery operations in metropolitan areas, Since metropolitan areas handle the
highest order volume and have the most delayed deliveries because of the jam traffic so special attention should be given
to jam traffic conditions.The company should also improve delivery capacity in semi-urban areas to reduce their 
exceptionally high average delivery time.

## Screenshots
https://github.com/AnalysisByShakib/Amazon-Delivery-performance-Analysis-Report-using-SQL-and-Power-BI/commit/f59b6e474962d61cc6111bf6d7ed6ec9dcb01c45

## Business Impact
Amazon's delivery logistics management can use these insights and recommendations to improve delivery efficiency, reduce operational delays, optimize delivery operations, enhance customer satisfaction, and make data-driven decisions.
