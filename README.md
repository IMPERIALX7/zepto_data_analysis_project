# Zepto Data Analysis | SQL

A SQL-based exploratory data analysis project on Zepto product data, focused on understanding product pricing, discounts, stock availability, and inventory across categories.

## Project Overview

This project uses **PostgreSQL** to explore and analyse Zepto's product-level data. SQL queries are used to inspect data quality, clean records, and answer business-oriented questions about pricing, discounts, and inventory.

## Tools & Technologies

- **Database:** PostgreSQL
- **Query Language:** SQL
- **Key SQL Concepts:** Aggregations, filtering, sorting, `GROUP BY`, `HAVING`, `CASE`, `DISTINCT`, and data modification statements

## Dataset

The dataset contains product-level information, including:

- Product name and category
- MRP and discounted selling price
- Discount percentage
- Available quantity and product quantity
- Product weight
- Stock availability status

## Project Workflow

1. **Data exploration** — inspected records, categories, stock status, repeated product names, and missing values.
2. **Data cleaning** — checked for zero-price records, removed records with an MRP of zero, and converted price values from paise to rupees.
3. **Data analysis** — wrote SQL queries to answer business questions related to discounts, pricing, and inventory.

## Business Questions

The analysis addresses the following questions:

1. Which are the top 10 products by discount percentage?
2. Which high-MRP products are currently out of stock?
3. What is the estimated inventory value by product category?
4. Which products have an MRP above ₹500 and a discount below 10%?
5. Which five categories have the highest average discount?
6. What is the price per gram of products weighing more than 100 grams?
7. How can products be grouped into Low, Medium, and Bulk weight categories?
8. What is the total inventory weight in each category?

## Repository Contents

| File | Description |
|---|---|
| `zepto_data_analysis_sql_queries.sql` | SQL table creation, exploration, cleaning, and analysis queries |
| `zepto_v2.csv` | Source dataset *(use the exact CSV filename in your repository)* |
| `README.md` | Project documentation |

## Key SQL Skills Demonstrated

- Data exploration and data quality checks
- Data cleaning using `DELETE` and `UPDATE`
- Aggregation using `SUM`, `AVG`, and `COUNT`
- Grouping and filtering with `GROUP BY` and `HAVING`
- Conditional categorisation using `CASE`
- Sorting, ranking-style analysis, and result limiting
- Business-focused analysis of product and inventory data

## Note on Metric Interpretation

The category-level revenue calculation uses `discountedSellingPrice × availableQuantity`. This is an **estimated value of available inventory**, not confirmed sales revenue. Actual revenue would require sales or transaction data.

---

*This project was created to practise SQL and demonstrate data analysis using a retail product dataset.*
