
/* ============================================================
                    BASIC SALES ANALYSIS
============================================================ */

-- TOTAL REVENUE GENERATED  >> 11370043.99000003
SELECT SUM(Order_Amount) AS "Total Revenue" FROM ecom.ecom;

-- TOTAL NUMBER OF ORDERS >>> 30000
SELECT COUNT(*) AS "TOTAL ORDERS" FROM ecom.ecom;

-- What is the average order value >>> 379.00146633333435
USE ecom;
SELECT AVG(Order_Amount) AS "average order value" FROM ecom;
-- What is the highest-value order? >>> 10314.27

SELECT MAX(Order_Amount) AS "highest-value order" FROM ecom;

-- What is the lowest-value order? >>> 6.67

SELECT MIN(Order_Amount) AS "lowest-value order" FROM ecom; 

/* How much revenue was generated each month?
  Result :                                  */
SELECT  MONTHNAME(Order_Date) AS " MONTHNAME", ROUND(SUM(Order_Amount),2) AS "REVENUE" FROM ecom
GROUP BY MONTHNAME(Order_Date);

/* Which month generated the highest revenue?
Result:August                                   */

SELECT  MONTHNAME(Order_Date) AS " MONTHNAME", ROUND(SUM(Order_Amount),2) AS "REVENUE" FROM ecom
GROUP BY MONTHNAME(Order_Date)
ORDER BY REVENUE desc limit 1;

/* How much revenue was generated each quarter? 
   Result :                                            */
SELECT Quarter, ROUND(SUM(Order_Amount),2) AS "Revenue_Per_Quarter"  FROM ecom
GROUP BY Quarter ;

/* How much revenue was generated each year? 
 Result :                            */
 SELECT Year, ROUND(SUM(Order_Amount),2) AS "Revenue_Per_Year"  FROM ecom
GROUP BY Year ;

/* What is the average number of items per order?
Result :  3                          */

SELECT ROUND(AVG(Quantity)) AS "Average_num" FROM ecom;



 
 







