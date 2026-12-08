-- Food Waste Intelligence | MySQL 8+
-- Run this script after creating/using your database.
CREATE DATABASE IF NOT EXISTS food_waste_db;
USE food_waste_db;

DROP TABLE IF EXISTS food_waste;
CREATE TABLE food_waste (
    record_id INT PRIMARY KEY,
    waste_date DATE NOT NULL,
    city VARCHAR(50) NOT NULL,
    source_type VARCHAR(50) NOT NULL,
    food_category VARCHAR(50) NOT NULL,
    quantity_kg DECIMAL(10,2) NOT NULL,
    unit_cost_inr DECIMAL(10,2) NOT NULL,
    waste_value_inr DECIMAL(12,2) NOT NULL,
    waste_reason VARCHAR(80) NOT NULL,
    disposition VARCHAR(50) NOT NULL
);

-- Import dataset/food_waste.csv using MySQL Workbench Table Data Import Wizard.
-- If using LOAD DATA LOCAL INFILE, enable local_infile and adjust the absolute path.
-- LOAD DATA LOCAL INFILE 'C:/path/to/food_waste.csv'
-- INTO TABLE food_waste FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n' IGNORE 1 ROWS
-- (record_id, @waste_date, city, source_type, food_category, quantity_kg,
--  unit_cost_inr, waste_value_inr, waste_reason, disposition)
-- SET waste_date = STR_TO_DATE(@waste_date, '%Y-%m-%d');

-- 1. Overall KPIs
SELECT COUNT(*) AS total_records,
       ROUND(SUM(quantity_kg),2) AS total_waste_kg,
       ROUND(SUM(waste_value_inr),2) AS total_waste_value_inr,
       ROUND(AVG(quantity_kg),2) AS avg_waste_per_record_kg
FROM food_waste;

-- 2. Waste by food category
SELECT food_category, ROUND(SUM(quantity_kg),2) AS waste_kg,
       ROUND(SUM(waste_value_inr),2) AS waste_value_inr
FROM food_waste GROUP BY food_category ORDER BY waste_kg DESC;

-- 3. Waste by city
SELECT city, ROUND(SUM(quantity_kg),2) AS waste_kg,
       ROUND(SUM(waste_value_inr),2) AS waste_value_inr
FROM food_waste GROUP BY city ORDER BY waste_value_inr DESC;

-- 4. Monthly trend
SELECT DATE_FORMAT(waste_date, '%Y-%m') AS waste_month,
       ROUND(SUM(quantity_kg),2) AS waste_kg,
       ROUND(SUM(waste_value_inr),2) AS waste_value_inr
FROM food_waste GROUP BY DATE_FORMAT(waste_date, '%Y-%m')
ORDER BY waste_month;

-- 5. Main causes
SELECT waste_reason, COUNT(*) AS incidents,
       ROUND(SUM(quantity_kg),2) AS waste_kg
FROM food_waste GROUP BY waste_reason ORDER BY waste_kg DESC;

-- 6. Source performance
SELECT source_type, ROUND(SUM(quantity_kg),2) AS waste_kg,
       ROUND(SUM(waste_value_inr),2) AS waste_value_inr,
       ROUND(AVG(quantity_kg),2) AS avg_kg_per_record
FROM food_waste GROUP BY source_type ORDER BY waste_kg DESC;

-- 7. Disposal / recovery mix
SELECT disposition, COUNT(*) AS records,
       ROUND(SUM(quantity_kg),2) AS quantity_kg,
       ROUND(100 * SUM(quantity_kg) / (SELECT SUM(quantity_kg) FROM food_waste),2) AS pct_of_total_kg
FROM food_waste GROUP BY disposition ORDER BY quantity_kg DESC;

-- 8. High-value waste records (top 10)
SELECT * FROM food_waste ORDER BY waste_value_inr DESC LIMIT 10;

-- 9. Day-of-week pattern
SELECT DAYNAME(waste_date) AS weekday,
       DAYOFWEEK(waste_date) AS weekday_order,
       ROUND(SUM(quantity_kg),2) AS waste_kg
FROM food_waste GROUP BY weekday, weekday_order ORDER BY weekday_order;

-- 10. Monthly category pivot-style summary
SELECT DATE_FORMAT(waste_date, '%Y-%m') AS waste_month,
       SUM(CASE WHEN food_category='Bakery' THEN quantity_kg ELSE 0 END) AS bakery_kg,
       SUM(CASE WHEN food_category='Dairy' THEN quantity_kg ELSE 0 END) AS dairy_kg,
       SUM(CASE WHEN food_category='Fruits' THEN quantity_kg ELSE 0 END) AS fruits_kg,
       SUM(CASE WHEN food_category='Vegetables' THEN quantity_kg ELSE 0 END) AS vegetables_kg,
       SUM(CASE WHEN food_category='Prepared Meals' THEN quantity_kg ELSE 0 END) AS prepared_meals_kg
FROM food_waste GROUP BY waste_month ORDER BY waste_month;
