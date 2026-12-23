--Amazon Delivery Performance Cleaning & Analysis Using SQL 

--CREATING DATABASE 
CREATE DATABASE Delivery_Performance_DB;

--USING DATABASE
USE Delivery_Performance_DB;

--VERIFYING IMPORTED DATA AND ROW
SELECT *
FROM amazon_delivery;

SELECT COUNT(*) AS Row_Count
FROM Amazon_Delivery;

----CREATING TABLE AND INSERTING VALUESE

SELECT *
INTO Amazon_Delivery_Performance
FROM amazon_delivery;

--VERIFY TABLE
SELECT *
FROM Amazon_Delivery_Performance;

--DATA CLEANING
--CHANGING DATA TYPE
ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Order_ID VARCHAR(50);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Agent_Age TINYINT;

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Agent_Rating DECIMAL(2,1);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Order_Time TIME(0);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Pickup_Time TIME(0);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Weather VARCHAR(20);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Traffic VARCHAR(20);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Vehicle VARCHAR(20);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Area VARCHAR(20);

ALTER TABLE Amazon_Delivery_Performance
ALTER COLUMN Category VARCHAR(50);


--FINDING DUPLICATE VALUESE
SELECT *
FROM Amazon_Delivery_Performance;

SELECT
Order_ID,Agent_Age,Agent_Rating,Store_Latitude,Store_Longitude,Drop_Latitude,Drop_Longitude,Order_Date,Order_Time,Pickup_Time,
Weather,Traffic,Vehicle,Area,Delivery_Time,Category,
COUNT(*) AS Duplicate_Count
FROM Amazon_Delivery_Performance
GROUP BY Order_ID,Agent_Age,Agent_Rating,Store_Latitude,Store_Longitude,Drop_Latitude,Drop_Longitude,Order_Date,Order_Time,
Pickup_Time,Weather,Traffic,Vehicle,Area,Delivery_Time,Category
HAVING COUNT(*) > 1;

--FINDING AND HANDLING MISSING OR NULL VALUESE
--1
SELECT *
FROM Amazon_Delivery_Performance
WHERE Agent_Rating IS NULL;

--2
SELECT *
FROM Amazon_Delivery_Performance
WHERE Order_Time IS NULL;

--HANDLING NaN VALUESE
--1
SELECT *
FROM Amazon_Delivery_Performance
WHERE Traffic = 'NaN';

UPDATE Amazon_Delivery_Performance
SET Traffic = 'Unknown'
WHERE Traffic = 'NaN';

SELECT COUNT(*) AS Row_Count
FROM Amazon_Delivery_Performance;
--2
SELECT *
FROM Amazon_Delivery_Performance
WHERE Weather = 'NaN';

UPDATE Amazon_Delivery_Performance
SET Weather = 'Unknown'
WHERE Weather = 'NaN';

SELECT COUNT(*) AS Row_Count
FROM Amazon_Delivery_Performance;

--CORRECTING VEHICLES NAME
--1 
UPDATE Amazon_Delivery_Performance
SET Vehicle = 'Motorcycle'
WHERE Vehicle = 'motorcycle';
--2
UPDATE Amazon_Delivery_Performance
SET Vehicle = 'Scooter'
WHERE Vehicle = 'scooter';
--3
UPDATE Amazon_Delivery_Performance
SET Vehicle = 'Van'
WHERE Vehicle = 'van';

--REMOVING SPACES
SELECT *
FROM Amazon_Delivery_Performance;

UPDATE Amazon_Delivery_Performance
SET
Weather = TRIM(Weather),
Traffic = TRIM(Traffic),
Vehicle = TRIM(Vehicle),
Area = TRIM(Area),
Category = TRIM(Category);

--CHECKING SPACES

SELECT *
FROM Amazon_Delivery_Performance
WHERE Weather <> TRIM(Weather)
OR Traffic <> TRIM(Traffic)
OR Vehicle <> TRIM(Vehicle)
OR Area <> TRIM(Area)
OR Category <> TRIM(Category);

--CREATING A NEW COLUMN DELIVERY STATUS
SELECT *
FROM Amazon_Delivery_Performance;

ALTER TABLE Amazon_Delivery_Performance
ADD Delivery_Status VARCHAR(20);

--UPDATING 
UPDATE Amazon_Delivery_Performance
SET Delivery_Status = 
CASE
WHEN Delivery_Time <= 60 THEN 'On Time'
ELSE 'Delayed'
END;

--CREATING NEW COLUMN AGE GROUP

ALTER TABLE Amazon_Delivery_Performance
ADD Agent_Age_Group VARCHAR(20);

UPDATE Amazon_Delivery_Performance
SET Agent_Age_Group =
CASE
WHEN Agent_Age BETWEEN 15 AND 20 THEN  '15-20'
WHEN Agent_Age BETWEEN 21 AND 30 THEN  '21-30'
WHEN Agent_Age BETWEEN 31 AND 40 THEN  '31-40'
ELSE '41-50'
END;

--ANALYSIS
-- 1 Delivery Performance Analysis

--What is the total number of orders? KPI
SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Amazon_Delivery_Performance;

--What is the average delivery time? KPI
SELECT AVG(CAST(Delivery_Time AS DECIMAL(10,1))) AS AVG_Delivery_Time
FROM Amazon_Delivery_Performance;

--What percentage of deliveries are completed on time? KPI
SELECT
SUM(CASE
WHEN Delivery_Status = 'On Time' THEN 1 
ELSE 0
END) * 100.0 / NULLIF(COUNT(Delivery_Time),0) AS On_Time_Delivery_Percentage
FROM Amazon_Delivery_Performance;

--How many deliveries are delayed? KPI
SELECT 
COUNT(*) AS Total_Delayed_Delivery
FROM Amazon_Delivery_Performance
WHERE Delivery_Time > 60;  

--How many deliveriese are on time or delayed by category ?   done
SELECT Category,
SUM(CASE
WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0
END) AS Delivery_On_Time,
SUM(CASE
WHEN Delivery_Status = 'Delayed' THEN 1 ELSE 0
END) AS Delivery_Delayed
FROM Amazon_Delivery_Performance
GROUP BY Category
ORDER BY Delivery_On_Time,Delivery_Delayed ASC;


--Which vehicle has the highest delivery ?  done check
SELECT Vehicle,
Count(*) AS Total_Delivery
FROM Amazon_Delivery_Performance
GROUP BY Vehicle
ORDER BY Total_Delivery DESC;   


--Which time of day  has the highest delivery volume? (Hour)  done
SELECT *
FROM Amazon_Delivery_Performance;

SELECT DATEPART(HOUR,Order_Time) AS Order_Hour,
Count(*) AS Total_Orders
FROM Amazon_Delivery_Performance
GROUP BY DATEPART(HOUR,Order_Time)
ORDER BY Total_Orders DESC;


--Which time of day has the longest delivery time ?  done
SELECT DATEPART(HOUR,Order_Time) AS Delivery_Hour,
AVG(Delivery_Time) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY DATEPART(HOUR,Order_Time)
ORDER BY Average_Delivery_Time DESC;

--How does delivery time change by order date ? (Day) done 
SELECT DATENAME(WEEKDAY,Order_Date) AS Order_Day,
AVG(Delivery_Time) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY DATENAME(WEEKDAY,Order_Date)
ORDER BY Average_Delivery_Time ASC;


-- 2 Delivery Agent Performance
--What is the average rating of delivery agents? KPI
SELECT *
FROM Amazon_Delivery_Performance;

SELECT AVG(Agent_Rating) AS Avg_Rating 
FROM Amazon_Delivery_Performance;

--Which Age delivery agents have the highest ratings?  done
SELECT Agent_Age_Group,
ROUND(AVG(Agent_Rating),2) AS Highest_Raing
FROM Amazon_Delivery_Performance
GROUP BY Agent_Age_Group
ORDER BY Highest_Raing DESC;

--What is the Average Agent Rating by Area ? done
SELECT Area,
AVG(Agent_Rating) AS Avg_Delivery_Time 
FROM Amazon_Delivery_Performance
GROUP BY Area
ORDER BY Avg_Delivery_Time ASC; 

--Does agent age show any relationship with delivery time?   done
SELECT Agent_Age_Group,
AVG(Delivery_Time) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Agent_Age_Group
ORDER BY Average_Delivery_Time ASC;

--Which Agent Age Group perform best in traffic ?
SELECT Agent_Age_Group,
Traffic,
AVG(CAST(Delivery_Time AS DECIMAL(10,2))) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Agent_Age_Group,
Traffic
ORDER BY Traffic,Average_Delivery_Time ASC;
	

--Which Age delivery agents handle the most orders?
SELECT Agent_Age_Group,
COUNT(Order_ID) AS Total_Orders
FROM Amazon_Delivery_Performance
GROUP BY Agent_Age_Group
ORDER BY Total_Orders DESC;

-- 3 Weather and Traffic Analysis
SELECT *
FROM Amazon_Delivery_Performance;

--Which vehicle types have the longest delivery times during different traffic conditions? done
SELECT 
Vehicle,
Traffic,
AVG(Delivery_Time) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Vehicle,Traffic
ORDER BY Average_Delivery_Time DESC; 

--Which traffic conditions are associated with longer delivery times? done
SELECT Traffic,
AVG(Delivery_Time) AS Longer_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Traffic
ORDER BY Longer_Delivery_Time DESC; 

--What is the average delivery time under different weather conditions?   done 
SELECT Weather,
AVG(Delivery_Time ) AS Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Weather
ORDER BY Average_Delivery_Time DESC;

--Which vehicle types perform best under different weather conditions? 
SELECT Vehicle,
Weather,
AVG(Delivery_Time) AS Avg_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Vehicle,Weather
ORDER BY Avg_Delivery_Time; 


--How does delivery delay percentage vary across different areas under Jam traffic?  done

SELECT *
FROM Amazon_Delivery_Performance;

SELECT
Area,
COUNT(*) AS Total_Delivery,
SUM(CASE
WHEN Delivery_Status = 'Delayed' THEN 1
ELSE 0
END) AS Delayed_Delivery,
ROUND(SUM(CASE
WHEN Delivery_Status = 'Delayed' THEN 1
ELSE 0.0
END) * 100.0 / NULLIF(COUNT(*),0),2) AS Delayed_Delivery_Percentage
FROM Amazon_Delivery_Performance
WHERE Traffic = 'Jam'
GROUP BY Area
ORDER BY Delayed_Delivery_Percentage DESC;

-- 4 Location-Based Delivery Analysis
SELECT *
FROM Amazon_Delivery_Performance;

--Which areas have the highest number of deliveries? done
SELECT Area,
COUNT(*) AS Total_Delivery
FROM Amazon_Delivery_Performance
GROUP BY Area
ORDER BY Total_Delivery DESC;

--Which areas have the longest average delivery time? done
SELECT Area,
AVG(Delivery_Time) AS Longest_Average_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Area 
ORDER BY Longest_Average_Delivery_Time DESC;

--How does delivery performance differ between urban and other areas ? 
SELECT Area,
SUM(CASE
WHEN Delivery_Status = 'On Time' THEN 1 
ELSE 0 
END) AS Delivery_On_Time,
SUM(CASE
WHEN Delivery_Status = 'Delayed' THEN 1
ELSE 0
END) AS Delayed_Delivery
FROM Amazon_Delivery_Performance
GROUP BY Area

--Which vehicle type performs best in different areas by Delivery time? done
SELECT Vehicle,Area,
AVG(CAST(Delivery_Time AS decimal(10,2))) AS Delivery_Performance
FROM Amazon_Delivery_Performance
GROUP BY Vehicle,Area   
ORDER BY Delivery_Performance ASC;

--How does delivery performance differ in traffic and area?  Done
SELECT *
FROM Amazon_Delivery_Performance;

SELECT Traffic,
Area,
AVG(Delivery_Time) as Avg_Delivery_Time
FROM Amazon_Delivery_Performance
GROUP BY Traffic,Area
ORDER BY Avg_Delivery_Time ASC; 

