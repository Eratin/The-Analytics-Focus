/*==============================================================
                 Product Analysis
  ============================================================== */



/* Which 10 products generate the highest revenue? */
use ecom;
select Product_ID, round(sum(Order_Amount),2) as "Revenue" from ecom
group by Product_ID
order by Revenue desc limit 10;



/* Top Product per Category */

with cte as (SELECT Product_Category,
       Product_ID, 
       SUM(Order_Amount) AS "revenue", 
       DENSE_RANK() OVER (PARTITION BY Product_Category ORDER BY SUM(Order_Amount) DESC) AS "product_rank" -- Fixed parenthesis & alias
FROM ecom
GROUP BY Product_Category, Product_ID)

select Product_ID , Product_Category from cte 
where product_rank =1; 

/* ====================================================================================
PURPOSE: Identify top 5 products consuming disproportionate warehouse capacity 
         while returning sub-15% profit margins.
METRICS ACCESSED: Quantity (Volume), Profit_Margin_Percent (Efficiency), Product_ID
==================================================================================== */

SELECT 
    Product_ID,
    Product_Category,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(AVG(Profit_Margin_Percent), 2) AS avg_profit_margin_pct,
    ROUND(SUM(Profit_Amount), 2) AS total_net_profit
FROM ecom
GROUP BY Product_ID, Product_Category
HAVING AVG(Profit_Margin_Percent) < 15.00
ORDER BY total_quantity_sold DESC
LIMIT 5;

/*  Check which specific product sub-categories are making the most cash vs. 
	which ones bring in high sales but have weak profit margins. */

SELECT 
    Product_Category,
    Product_SubCategory,
    ROUND(SUM(Order_Amount), 2) AS total_gross_revenue,
    ROUND(SUM(Profit_Amount), 2) AS total_net_profit,
    ROUND((SUM(Profit_Amount) / SUM(Order_Amount)) * 100, 2) AS sub_category_margin_pct
FROM ecom
GROUP BY Product_Category, Product_SubCategory
ORDER BY total_net_profit DESC;

/* The average shipping cost for each product category */
select Product_Category , round(avg(Shipping_Cost),2) AS "avg_shipping_cost" from ecom
group by Product_Category 
order by avg_shipping_cost desc;


/* the average shipping cost for each shipping method */

SELECT 
    Shipping_Method, 
    ROUND(AVG(Shipping_Cost), 2) AS avg_shipping_cost 
FROM ecom
GROUP BY Shipping_Method 
ORDER BY avg_shipping_cost DESC;


/* Check if low-value orders are costing us too much to ship, or if shipping 
         costs scale healthily as customer order sizes increase.
	Result : Medium value orders are costing equivalent to large orders meanwhile smaller orders are costing less here */
         
         SELECT 
    CASE 
        WHEN Order_Amount < 50 THEN 'Low-Value Micro Orders (<$50)'
        WHEN Order_Amount >= 50 AND Order_Amount <= 150 THEN 'Mid-Value Standard Orders ($50-$150)'
        ELSE 'High-Value VIP Orders (>$150)'
    END AS order_value_segment,
    COUNT(*) AS total_orders,
    ROUND(AVG(Shipping_Cost), 2) AS avg_shipping_cost
FROM ecom
GROUP BY 
    CASE 
        WHEN Order_Amount < 50 THEN 'Low-Value Micro Orders (<$50)'
        WHEN Order_Amount >= 50 AND Order_Amount <= 150 THEN 'Mid-Value Standard Orders ($50-$150)'
        ELSE 'High-Value VIP Orders (>$150)'
    END
ORDER BY avg_shipping_cost DESC;








 


