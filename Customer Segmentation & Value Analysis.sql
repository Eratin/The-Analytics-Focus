/* ================================================================
          Customer Segmentation & Value Analysis
   ================================================================ */       
   

/*Our top 10 VIP customers by total spend, and see if they buy in massive 
  bulk orders or just place small, frequent orders
         
	Result :  Some of them do buy in large numbers */

SELECT 
    Customer_ID,
    COUNT(Order_Amount) AS total_orders_placed,
    ROUND(SUM(Order_Amount), 2) AS total_lifetime_spend,
    ROUND(AVG(Order_Amount), 2) AS avg_order_value
FROM ecom
GROUP BY Customer_ID
ORDER BY total_lifetime_spend DESC
LIMIT 10;


/* Group our entire customer base by how many times they've bought from us to 
   see if we are good at retaining people or losing them after one purchase 
   Result :  There are 1066 one time buyers in 8683 customers*/
   
   SELECT 
    orders_placed_bucket,
    COUNT(Customer_ID) AS total_customers
FROM (
    SELECT 
        Customer_ID,
        CASE 
            WHEN COUNT(*) = 1 THEN '1: One-Time Buyer'
            WHEN COUNT(*) BETWEEN 2 AND 4 THEN '2: Repeat Shopper (2-4 orders)'
            ELSE '3: Loyal VIP (5+ orders)'
        END AS orders_placed_bucket
    FROM ecom
    GROUP BY Customer_ID
) AS customer_counts
GROUP BY orders_placed_bucket
ORDER BY orders_placed_bucket;



/*What percentage of our total revenue is driven by our top 10% of customers
Result :  32.13%    */

WITH Customer_Spend AS (
    SELECT 
        Customer_ID,
        SUM(Order_Amount) AS total_spend,
        PERCENT_RANK() OVER (ORDER BY SUM(Order_Amount) DESC) AS spend_rank
    FROM ecom
    GROUP BY Customer_ID
)
SELECT 
    CASE 
        WHEN spend_rank <= 0.10 THEN 'Top 10% Power Users'
        ELSE 'Remaining 90% Public'
    END AS customer_tier,
    ROUND(SUM(total_spend), 2) AS tier_revenue,
    ROUND((SUM(total_spend) / (SELECT SUM(Order_Amount) FROM ecom)) * 100, 2) AS revenue_share_pct
FROM Customer_Spend
GROUP BY 
    CASE 
        WHEN spend_rank <= 0.10 THEN 'Top 10% Power Users'
        ELSE 'Remaining 90% Public'
    END;
    
    
/* Month-over-Month (MoM) revenue growth trend*/

WITH Monthly_Sales AS (
    SELECT 
        DATE_FORMAT(Order_Date, '%Y-%m') AS order_month,
        SUM(Order_Amount) AS current_month_revenue
    FROM ecom
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT 
    order_month,
    ROUND(current_month_revenue, 2) AS current_month_revenue,
    ROUND(LAG(current_month_revenue) OVER (ORDER BY order_month), 2) AS previous_month_revenue,
    ROUND(((current_month_revenue - LAG(current_month_revenue) OVER (ORDER BY order_month)) 
           / LAG(current_month_revenue) OVER (ORDER BY order_month)) * 100, 2) AS mom_growth_pct
FROM Monthly_Sales;


/* Days of the week generating the highest order volume and revenue
Result :  Wednesday is generating highest revenue*/
SELECT 
    DAYNAME(Order_Date) AS day_of_week,
    COUNT(*) AS total_orders_placed,
    ROUND(SUM(Order_Amount), 2) AS gross_revenue_generated,
    ROUND(AVG(Order_Amount), 2) AS average_basket_size
FROM ecom
GROUP BY DAYNAME(Order_Date), DAYOFWEEK(Order_Date)
ORDER BY DAYOFWEEK(Order_Date);

/*the quarterly sales trends*/
SELECT 
    YEAR(Order_Date) AS fiscal_year,
    QUARTER(Order_Date) AS fiscal_quarter,
    COUNT(*) AS total_orders,
    ROUND(SUM(Order_Amount), 2) AS quarterly_revenue
FROM ecom
GROUP BY YEAR(Order_Date), QUARTER(Order_Date)
ORDER BY fiscal_year DESC, fiscal_quarter DESC;



   
   
   
   
   
         