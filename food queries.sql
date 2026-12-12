CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE food_delivery (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    restaurant_id VARCHAR(50),
    order_date VARCHAR(50),
    order_time VARCHAR(50),
    day_of_week VARCHAR(20),
    city VARCHAR(50),
    delivery_eta VARCHAR(50),
    customer_segment VARCHAR(50),
    restaurant_segment VARCHAR(50),
    cuisine_type VARCHAR(50),
    food_item_count INT,
    order_value DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50)
);
USE food_delivery_db;
DROP TABLE IF EXISTS food_delivery;
CREATE TABLE food_delivery (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    restaurant_id VARCHAR(50),
    driver_id VARCHAR(50),
    order_date VARCHAR(50),
    order_hour INT,
    day_of_week VARCHAR(20),
    city VARCHAR(50),
    delivery_area VARCHAR(50),
    customer_type VARCHAR(50),
    restaurant_type VARCHAR(50),
    items_count INT,
    delivery_fee DECIMAL(10,2),
    fee_total DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50)
);
USE food_delivery_db;

-- 1. Local infile enable pandrom
SET GLOBAL local_infile = 1;

-- 2. Data-va fast-ah import pandrom (Path-ah unga computer-ku thakka maathikonga)
LOAD DATA LOCAL INFILE 'C:/Users/nithi/OneDrive/Documents/Food_Delivery_Project/food_delivery_orders.csv'
INTO TABLE food_delivery
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT 
    city, 
    COUNT(order_id) AS Total_Orders
FROM food_delivery
GROUP BY city
ORDER BY Total_Orders DESC
LIMIT 5;
SELECT 
    payment_method, 
    COUNT(order_id) AS Total_Orders,
    SUM(fee_total) AS Total_Revenue
FROM food_delivery
GROUP BY payment_method
ORDER BY Total_Revenue DESC;
SELECT 
    city, 
    ROUND(AVG(delivery_fee), 2) AS Avg_Delivery_Fee
FROM food_delivery
GROUP BY city
ORDER BY Avg_Delivery_Fee DESC;
SELECT 
    order_status, 
    COUNT(order_id) AS Total_Count
FROM food_delivery
GROUP BY order_status;
SELECT 
    restaurant_id, 
    SUM(fee_total) AS Total_Revenue
FROM food_delivery
GROUP BY restaurant_id
ORDER BY Total_Revenue DESC
LIMIT 5;