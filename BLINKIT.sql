CREATE DATABASE BLINKITDATA;
Use BLINKITDATA;

Select * From blinkit_table;
Select COUNT(*) from blinkit_table;

Update blinkit_table SET Item_Fat_Content =
CASE WHEN Item_Fat_Content In ('LF','low fat') THEN 'Low Fat'
WHEN Item_Fat_Content='reg' THEN 'Regular' 
ELSE Item_Fat_Content
END;


Select DISTINCT(Item_Fat_Content) From blinkit_table;

SELECT CONCAT(CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)),"M") As Total_Sales_Millions From blinkit_table;

SELECT CAST(AVG(Sales) AS DECIMAL(10,2)) As Average_Sales from blinkit_table;

SELECT CAST(AVG(Sales) AS DECIMAL(10,0)) As Average_Sales from blinkit_table;

SELECT Count(*) As Number_of_items From blinkit_table;

SELECT CONCAT(CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)),"M") As Total_Sales_Millions From blinkit_table WHERE ITEM_FAT_CONTENT='Low Fat';

SELECT CONCAT(CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)),"M") As Total_Sales_Millions From blinkit_table WHERE Outlet_Establishment_Year=2022;

SELECT CAST(AVG(rating) AS DECIMAL(10,2)) As Average_Rating from blinkit_table;

SELECT Item_Fat_Content, 
	CONCAT(CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)),"M") As Total_Sales_Millions,
	CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
From blinkit_table 
Group by Item_Fat_Content Order by 
Total_Sales_Millions DESC;

SELECT Item_Type, 
	CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) As Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
From blinkit_table 
Group by Item_Type 
Order by Total_Sales DESC LIMIT 5;

SELECT Item_Fat_Content,Outlet_Location_Type,
    CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) As Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
From blinkit_table
Group by Item_Fat_Content,Outlet_Location_Type 
Order by Total_Sales DESC;

SELECT 
    Outlet_Location_Type,
    SUM(
        CASE 
            WHEN Item_Fat_Content = 'Low Fat' 
            THEN Sales 
            ELSE 0 
        END
    ) / 1000 AS Low_Fat,
    SUM(
        CASE 
            WHEN Item_Fat_Content = 'Regular' 
            THEN Sales 
            ELSE 0 
        END
    ) / 1000 AS Regular
FROM blinkit_table
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;

SELECT 
    Outlet_Location_Type,
    Avg(
        CASE 
            WHEN Item_Fat_Content = 'Low Fat' 
            THEN Sales 
            ELSE 0 
        END
    ) AS Low_Fat,
    Avg(
        CASE 
            WHEN Item_Fat_Content = 'Regular' 
            THEN Sales 
            ELSE 0 
        END
    )AS Regular
FROM blinkit_table
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;

SELECT 
    Outlet_Establishment_Year,
    CAST(SUM(Sales)/1000 AS DECIMAL(10,2)) As Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
FROM blinkit_table
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year ASC;

SELECT 
    Outlet_Size,
    CAST(SUM(Sales) As Decimal(10,2)) As Total_Sales,
    CONCAT(
        ROUND(SUM(Sales) * 100 / (SELECT SUM(Sales) FROM blinkit_table), 2),
        '%'
    ) AS Sales_Percentage
FROM blinkit_table
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

Select Outlet_Location_Type,
CAST(SUM(Sales) As Decimal(10,2)) As Total_Sales,
CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
From blinkit_table
Group by Outlet_Location_Type
Order by Total_Sales DESC;

Select Outlet_Type,
    CAST(SUM(Sales) As Decimal(10,2)) As Total_Sales,
    CONCAT(
        ROUND(SUM(Sales) * 100 / (SELECT SUM(Sales) FROM blinkit_table), 2),
        '%'
    ) AS Sales_Percentage,
	CAST(AVG(Sales) AS DECIMAL(10,2)) AS Average_Sales,
	CAST(AVG(Rating) AS DECIMAL(10,2))  AS Average_Rating
From blinkit_table
Group by Outlet_Type
Order by Total_Sales DESC;

