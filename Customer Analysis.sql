/* ============================================================
                    CUSTOMER ANALYSIS
============================================================ */
use ecom;
/* How many unique number of customers we have ?
 Result : 8683                                 */
 
SELECT COUNT(DISTINCT Customer_ID) AS " unique_customers"
FROM ecom;

/* Who are the top 10 customers by spending?
   Result:                                   */
select Customer_ID, round(sum(Order_Amount),2) as "Spending"  from ecom
group by Customer_ID
order by Spending desc limit 10;

/* What percentage of total revenue is contributed by the Top 10 customers
Result : 0.8 %                                     */
with cte as (select Customer_ID, sum(Order_Amount) as "Spending"  from ecom
group by Customer_ID
order by Spending desc limit 10)
select round((sum(Spending)/ (select sum(Order_Amount) from ecom))*100,2) as"per_10_revenue" from cte;

/* Which customer placed the highest number of orders?
Result : CUST000031									*/
select Customer_ID,count(*) as "number_of_orders"  from ecom
group by Customer_ID
order by number_of_orders desc limit 1 ;

/* What is the average spending per customer? 
   Result: 1309.46                            */
with cte as(select Customer_ID, sum(Order_Amount) as"spending" from ecom
group by Customer_ID)
select round(avg(spending),2) as"avg_spending_per_customer" from cte;

/* Which gender contributes the highest revenue?
Result : Female                               */

select Customer_Gender, round(sum(Order_Amount),2) as"spending" from ecom
group by Customer_Gender
order by spending desc limit 1;

/* Which age group places the most orders? 
 Result :  Middle-Age (35,50]                          */

with cte as(select *, 
                     case
                          when Customer_Age >= 18 and Customer_Age <= 25 then "Young"
                          when Customer_Age >= 26 and Customer_Age <= 35   then "Adulthood"
                          when Customer_Age > 35 and Customer_Age <= 50  then "Middle-age"
                          when Customer_Age > 50 then "Elder man"
                          else "not_known"
		           end as "Age_group"
from ecom)

select Age_group,count(*) as "no_of_orders" from cte
group by Age_group
order by no_of_orders desc limit 1;
/* Which customer segment generates the most revenue?
Result :  Returning                              */

select Customer_Segment,round(sum(Order_Amount),2) as "Revenue" from ecom
group by Customer_Segment
order by Revenue desc limit 1;

/* Which customer segment generates the most profit? 
Result:  Returning                                         */

select Customer_Segment,round(sum(Profit_Amount),2) as "Profit" from ecom
group by Customer_Segment
order by Profit desc limit 1;

/* "Identify repeat customers." 
  Result:                        */
select  Customer_ID,count(*) as "no_of_orders"from ecom
group by Customer_ID
having count(*) > 1
order by no_of_orders desc 




              
              















