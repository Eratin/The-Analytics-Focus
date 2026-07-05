
/* ====================================================================
        Advanced Efficiency & Profit Integrity Metrics 
   ===================================================================== */



/* Product sub-categories having the highest ratio of shipping costs to sales value */
use ecom;
SELECT 
    Product_Category,
    Product_SubCategory,
    ROUND(SUM(Shipping_Cost), 2) AS total_shipping_spent,
    ROUND(SUM(Order_Amount), 2) AS total_sales_value,
    ROUND((SUM(Shipping_Cost) / SUM(Order_Amount)) * 100, 2) AS shipping_to_sales_ratio_pct
FROM ecom
GROUP BY Product_Category, Product_SubCategory
ORDER BY shipping_to_sales_ratio_pct DESC;


/* 
Check if premium shipping tiers generate high net returns, or if paying 
for faster shipping methods kills our order profit margins. */

SELECT 
    Shipping_Method,
    ROUND(SUM(Shipping_Cost), 2) AS total_freight_cost,
    ROUND(SUM(Profit_Amount), 2) AS total_net_profit,
    ROUND(SUM(Profit_Amount) / SUM(Shipping_Cost), 2) AS profit_return_per_shipping_dollar
FROM ecom
GROUP BY Shipping_Method
ORDER BY profit_return_per_shipping_dollar DESC;

/*  Rank every customer based on their long-term value contribution so sales 
	and retention teams can isolate top accounts from low-tier buyers. */

SELECT 
    clv_tier,
    COUNT(Customer_ID) AS total_customer_count,
    ROUND(SUM(total_spend), 2) AS accumulated_sales,
    ROUND(SUM(total_net_profit), 2) AS accumulated_net_profit
FROM (
    SELECT 
        Customer_ID,
        SUM(Order_Amount) AS total_spend,
        SUM(Profit_Amount) AS total_net_profit,
        CASE 
            WHEN SUM(Order_Amount) > 500 THEN 'Platinum High-Value Account'
            WHEN SUM(Order_Amount) BETWEEN 150 AND 500 THEN 'Gold Medium-Value Account'
            ELSE 'Standard Low-Value Account'
        END AS clv_tier
    FROM ecom
    GROUP BY Customer_ID
) AS clv_matrix
GROUP BY clv_tier
ORDER BY accumulated_net_profit DESC;


/*  Finding the operational sweet-spots where certain product categories paired with 
         specific shipping models maximize company cash returns */

SELECT 
    Product_Category,
    Shipping_Method,
    COUNT(*) AS total_orders_fulfilled,
    ROUND(SUM(Profit_Amount), 2) AS accumulated_net_profit,
    ROUND(AVG(Profit_Amount), 2) AS average_profit_per_order
FROM ecom
GROUP BY Product_Category, Shipping_Method
ORDER BY accumulated_net_profit DESC;


