-- ====================================================================================
 --           MARKETING ROI & REGIONAL OPERATIONS DIAGNOSTICS
-- ====================================================================================

/* Finding out which marketing channels  bring in 
         the most profitable customers vs. channels where people only buy when using heavy coupons. */
SELECT 
    Traffic_Source,
    COUNT(*) AS total_orders,
    ROUND(SUM(Order_Amount), 2) AS total_revenue,
    ROUND(AVG(Discount_Amount), 2) AS avg_discount_given,
    ROUND(SUM(CASE WHEN Coupon_Used = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS coupon_utilization_rate_pct
FROM ecom
GROUP BY Traffic_Source
ORDER BY total_revenue DESC;


--  High-Value Membership Tiers & Device Preferences
SELECT 
    Membership_Status,
    Device_Type,
    COUNT(*) AS total_orders_placed,
    ROUND(AVG(Order_Amount), 2) AS avg_order_value,
    ROUND(SUM(Order_Amount), 2) AS total_segment_revenue
FROM ecom
GROUP BY Membership_Status, Device_Type
ORDER BY Membership_Status, total_segment_revenue DESC;


--  Regional Warehouse Profitability & Overhead Leaks
--   west warehouse is the most profitable one 
SELECT 
    Warehouse_Region,
    COUNT(*) AS total_orders_shipped,
    ROUND(SUM(Order_Amount), 2) AS total_gross_sales,
    ROUND(SUM(Discount_Amount), 2) AS total_discounts_absorbed,
    ROUND(SUM(Tax_Amount), 2) AS total_tax_paid,
    ROUND(SUM(Profit_Amount), 2) AS final_net_profit,
    ROUND((SUM(Profit_Amount) / SUM(Order_Amount)) * 100, 2) AS regional_profit_margin_pct
FROM ecom
GROUP BY Warehouse_Region
ORDER BY final_net_profit DESC;


--  Membership Payment Profiles & Average Transaction Size
SELECT 
    Membership_Status,
    Payment_Method,
    COUNT(*) AS transaction_count,
    ROUND(SUM(Order_Amount), 2) AS accumulated_spend,
    ROUND(AVG(Order_Amount), 2) AS average_spend_per_transaction
FROM ecom
GROUP BY Membership_Status, Payment_Method
ORDER BY Membership_Status, accumulated_spend DESC;



-- ====================================================================================
--           REVERSE LOGISTICS & CUSTOMER SENTIMENT DIAGNOSTICS
-- ====================================================================================

/*   Analyzing our supply chain speed to see if fulfillment delays (Delivery_Days) 
         are driving up our return rates and destroying our customer review scores. */
SELECT 
    CASE 
        WHEN Delivery_Days <= 2 THEN '1: Ultra-Fast (0-2 Days)'
        WHEN Delivery_Days BETWEEN 3 AND 5 THEN '2: Standard (3-5 Days)'
        ELSE '3: Delayed (6+ Days)'
    END AS delivery_speed_tier,
    COUNT(*) AS total_orders,
    ROUND(SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS return_rate_pct,
    ROUND(AVG(Review_Rating), 2) AS avg_customer_rating
FROM ecom
GROUP BY 
    CASE 
        WHEN Delivery_Days <= 2 THEN '1: Ultra-Fast (0-2 Days)'
        WHEN Delivery_Days BETWEEN 3 AND 5 THEN '2: Standard (3-5 Days)'
        ELSE '3: Delayed (6+ Days)'
    END
ORDER BY delivery_speed_tier;


/*    Calculate the exact amount of revenue and net profit we are bleeding due to 
         returned items across different product categories 
         Result :  Highest return rate is in fashion and we are loosing profit in Electronics */
SELECT 
    Product_Category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) AS total_returns,
    ROUND((SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS return_rate_pct,
    ROUND(SUM(CASE WHEN Returned = 'Yes' THEN Order_Amount ELSE 0 END), 2) AS refunded_revenue,
    ROUND(SUM(CASE WHEN Returned = 'Yes' THEN Profit_Amount ELSE 0 END), 2) AS lost_net_profit
FROM ecom
GROUP BY Product_Category
ORDER BY return_rate_pct DESC;