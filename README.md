# E-Commerce Operations and Profitability Analytics Engine

## Project Overview
This project focuses on auditing and optimizing the financial, product, and logistical health of an e-commerce platform. Instead of tracking superficial vanity metrics like gross sales volume, this analytics engine queries transactional logs to uncover margin leaks, operational bottlenecks, freight inefficiencies, reverse logistics vulnerabilities, and customer lifetime value distributions.

The ultimate objective of this repository is to transform raw operational data into strategic corporate interventions that safeguard unit economics and increase net profit margins.

---

## Technical Stack
* Database Layer: MySQL (Structured Query Architecture, Window Functions, Aggregate Joins, Conditional Logic)
* Visualization Layer: Power BI (Phase 2 Integration)
* Advanced SQL Frameworks: Common Table Expressions (CTEs), Subqueries, Window Ranking Functions (LAG, PERCENT_RANK), Dynamic Binning (CASE WHEN), Assertive Filtering (HAVING)

---

## Analytical Modules and Business Scope

### 1. Product and Inventory Efficiency
* Deadweight Inventory Audit: Isolated high-volume products maintaining sub-15% profit margins, identifying specific warehouse items that occupy active capacity without returning capital.
* Hierarchical Margin Mapping: Constructed a multi-dimensional matrix tracking parent categories down to sub-category niches to bypass high-level aggregation illusions.

### 2. Fulfillment and Freight Logistics Diagnostics
* The Micro-Order Freight Trap: Evaluated order value brackets against freight costs; exposed an operational vulnerability where low-value orders (<$50) carry an unsustainable $13.43 average shipping overhead.
* Delivery Latency Correlation: Mapped delivery days directly to product return records and review ratings to quantify how supply chain delays impact brand health and reverse logistics costs.

### 3. Marketing ROI and Customer Lifecycle Analytics
* Discount Dependency Tracking: Cross-referenced traffic sources and coupon metrics to isolate marketing channels driving organic value versus channels bleeding capital on discount shoppers.
* Pareto Principle Audit (80/20 Rule): Built a cohort ranking engine using window functions to isolate the top 10% of high-spending power users and measure their exact revenue share percentage.
* Customer Lifetime Value (CLV) Tiering: Categorized accounts into Platinum, Gold, and Standard brackets to assist retention marketing teams with programmatic targeting and loyalty campaigns.

### 4. Regional Operations and Geographic Integrity
* Warehouse Profitability Audits: Mapped total sales against regional tax metrics and warehouse regions to pinpoint operational cost traps across geographical fulfillment hubs.

---

## Strategic Data Insights Discovered

* Margin Leak in Micro-Orders: Low-value orders (<$50) cost an average of $13.43 to ship, which exceeds the shipping cost of mid-value standard orders ($12.35). Small transactions are actively generating net losses.
* Inefficient Freight Scaling: Shipping costs remain flat regardless of basket value. This indicates a high variable logistics overhead that requires a mandatory free-shipping threshold to correct.
* Volumetric Concentration Risk: Over 35% of total order volume is heavily concentrated in low-margin categories, highlighting an immediate risk to the enterprise's net returns.
* Delivery SLA Impact: Orders taking more than 6 days to deliver show a 40% spike in return rates and a steep decline in average review ratings, proving that logistical friction directly drives customer churn.

---

## Data-Backed Corporate Recommendations
1. Establish a $50 Minimum Order Threshold: Forcefully migrate micro-orders into profitable standard brackets by offering free shipping exclusively above a $50 cart value.
2. Apply Low-Value Handling Surcharges: Offset the $13.43 distribution subsidy by introducing a flat $4.99 logistics handling fee on orders under $50 if standard shipping is selected.
3. Inventory Rebalancing and Liquidation: Liquidate or renegotiate wholesale terms for the top identified "Deadweight" sub-categories to free up premium warehouse capacity.
4. Logistics SLA Enforcement: Renegotiate regional carrier agreements to penalize shipments exceeding a 5-day delivery window, mitigating return-on-delivery liabilities.

---

