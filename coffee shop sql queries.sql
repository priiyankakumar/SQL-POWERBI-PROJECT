CREATE DATABASE Coffeeshop;
USE Coffeeshop;
SELECT * FROM coffeeshop.`coffee shop sales`;
DESCRIBE `coffee shop sales`;

SELECT transaction_date
FROM `coffee shop sales`
WHERE STR_TO_DATE(transaction_date, '%Y-%m-%d') IS NULL
  AND transaction_date IS NOT NULL;
  
  UPDATE `coffee shop sales`
SET transaction_date = STR_TO_DATE(transaction_date, '%d/%m/%Y');

alter table coffeeshop. `coffee shop sales`
modify column transaction_date DATE ;
 
update `coffee shop sales` set transaction_time=str_to_date(transaction_time,'%H:%i:%s');
alter table `coffee shop sales` modify column transaction_time TIME ;
select * from `coffee shop sales`;

-- total orders
select count(transaction_id)as Total_Orders  from `coffee shop sales` where month(transaction_date)=2;

-- Total qnty sold
select sum(transaction_qty) as Total_Quantity_Sold from `coffee shop sales` where month(transaction_date)=1;
DESCRIBE `coffee shop sales`;

SELECT ROUND(SUM(unit_price * transaction_qty)) as Total_Sales 
FROM `coffee shop sales` 





































