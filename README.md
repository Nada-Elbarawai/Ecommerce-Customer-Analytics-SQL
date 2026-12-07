# E-Commerce Customer Analytics | SQL Server

## Project Overview

This project focuses on analyzing customer behavior and purchase patterns using SQL Server. The objective is to evaluate customer retention, segment customers based on completed orders, calculate Customer Lifetime Value (LTV), and explore query performance optimization.

The analysis was performed using a sample e-commerce database containing customer, product, order, and order-item data.

## Business Objectives

- Measure customer retention and repeat purchase behavior.
- Identify active and repeat customers.
- Segment customers based on completed order frequency.
- Calculate Customer Lifetime Value (LTV).
- Identify the top 10 customers by LTV.
- Analyze average LTV overall and across customer segments.
- Improve query performance using database indexing.

## Database Overview

**Database:** `Ecommerce_P2`

The database contains four main tables:

| Table | Description |
|---|---|
| Customers | Customer information, email, city, and signup date |
| Products | Product names, categories, prices, and stock quantities |
| Orders | Customer orders, dates, and order statuses |
| Order_Items | Order details, quantities, prices, and discounts |

### Database Relationships

- Customers → Orders: One-to-Many
- Orders → Order_Items: One-to-Many
- Products → Order_Items: One-to-Many

## Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL

## SQL Analysis & Project Workflow

### 1. Database Setup

- Created the `Ecommerce_P2` database.
- Created the four relational tables.
- Defined Primary Keys and Foreign Key constraints.
- Populated the database with sample e-commerce data.

### 2. Customer Retention Analysis

Used Common Table Expressions (CTEs) to calculate:

- Active Customers: Customers with at least one completed order.
- Repeat Customers: Customers with at least two completed orders.
- Repeat Purchase Rate: Percentage of active customers who made repeat purchases.

### 3. Customer Segmentation

Applied SQL `CASE` statements to classify customers based on completed order frequency:

| Segment | Completed Orders |
|---|---:|
| Gold | 10 or more |
| Silver | 7–9 |
| Bronze | 1–6 |

### 4. Customer Lifetime Value (LTV)

Calculated customer revenue using:

`Quantity × UnitPrice × (1 - DiscountPct)`

- Included completed orders only.
- Used CTEs to organize revenue calculations.
- Applied the `SUM()` Window Function with `PARTITION BY CustomerID` to calculate customer-level LTV.

### 5. LTV Analysis

Performed additional analysis to identify:

- Top 10 customers by LTV.
- Overall Average Customer LTV.
- Average LTV by customer segment.

### 6. Query Performance Optimization

- Reviewed the Actual Execution Plan.
- Identified the Clustered Index Scan on `Order_Items`.
- Created a Nonclustered Index on `OrderID`.
- Included `Quantity`, `UnitPrice`, and `DiscountPct` to support the LTV calculation.
- Compared execution plans before and after adding the index.

**Index Created:**

```sql
CREATE INDEX IX_OrderItems_OrderID
ON Order_Items (OrderID)
INCLUDE (Quantity, UnitPrice, DiscountPct);
```

## Key Business Findings

### Customer Retention

| KPI | Result |
|---|---:|
| Active Customers | 192 |
| Repeat Customers | 191 |
| Repeat Purchase Rate | 99.48% |
| Average LTV | 395,260.89 |

### Top Customer Finding

Customer ID 36 recorded an LTV of approximately **1,413,060**, which is more than three times the overall average LTV.

### Average LTV by Customer Segment

| Segment | Average LTV |
|---|---:|
| Bronze | 441,051.67 |
| Gold | 398,374.26 |
| Silver | 379,662.47 |

### Business Insights

- Customer retention is exceptionally strong in the analyzed dataset.
- High repeat purchase frequency does not necessarily mean higher customer value.
- Bronze customers recorded the highest average LTV despite having fewer completed orders.
- Customer prioritization should consider both purchase frequency and monetary value.

## Business Recommendations

- Combine purchase frequency and LTV when identifying high-value customers.
- Investigate customers with high LTV to understand their purchasing behavior.
- Develop retention strategies based on customer value, not order frequency alone.
- Continue monitoring customer retention and lifetime value together.

## Technical Learnings

Through this project, I practiced:

- Database creation and relational table design.
- Primary Keys and Foreign Keys.
- SQL Joins and Aggregations.
- Common Table Expressions (CTEs).
- CASE statements for customer segmentation.
- Window Functions and `PARTITION BY`.
- Customer Lifetime Value calculations.
- Execution Plan analysis.
- Nonclustered Indexing and query optimization.

## Project Files

| File | Description |
|---|---|
| [SQL Query.sql](SQL%20Query.sql) | Customer analytics queries and index creation |
| [Summary Analytics.docx](Summary%20Analytics.docx) | Findings summary and LTV analysis |
| [databasescript.docx](databasescript.docx) | Database creation and sample data generation script |

## Conclusion

This project demonstrates how SQL can be used to transform relational e-commerce data into meaningful customer insights. By combining retention analysis, customer segmentation, LTV calculations, and query optimization, the project provides a practical foundation for data-driven customer analysis and business decision-making.
