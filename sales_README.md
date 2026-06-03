# Global Sales Analysis Dashboard

**Author:** K D Dhaanya Aditi | IIT Delhi, Engineering Physics  
**Tools:** SQL (MySQL) · Tableau · Excel

---

## Overview

End-to-end sales analytics pipeline on an e-commerce dataset. SQL is used for data aggregation and transformation; Tableau for interactive visualisation. The workflow mirrors a Bain & Company case-team analytical deliverable.

---

## Dataset Schema

```
orders(order_id, customer_id, order_date, region, category,
       product_name, quantity, unit_price, discount, profit)

customers(customer_id, customer_name, segment, country)
```

> Dataset used: [Superstore Sales Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) (Kaggle)

---

## SQL Analyses (`queries.sql`)

| Query | Description |
|---|---|
| 1. Revenue by Region | Total revenue, orders, and avg order value per region |
| 2. Category Profit Analysis | Profit margin % by product category |
| 3. YoY Growth | Year-over-year revenue growth using window functions (CTE) |
| 4. Top 10 Products | Most profitable products by total profit |
| 5. Monthly Trend | Time-series revenue and profit for Tableau line chart |
| 6. Customer Segments | Revenue and profit margin by customer segment |
| 7. Discount Impact | How discount level correlates with profit — bucketed analysis |
| 8. Dashboard View | Master query powering the full Tableau dashboard |

---

## Tableau Dashboard

The dashboard visualises:
- 📊 **Revenue by region** — bar chart with filters
- 📈 **Monthly revenue trend** — time-series line chart
- 🥧 **Category profit breakdown** — pie / treemap
- 🗺️ **Geographic map** — revenue intensity by country/region
- 📉 **Discount vs profit scatter** — correlation analysis

---

## Key Findings

1. **Regional performance:** West region consistently outperforms others in revenue; Central shows highest profit margin %
2. **Category insight:** Technology products drive the most revenue; Furniture has the lowest profit margin despite high revenue
3. **Discount impact:** Orders with 30%+ discounts show negative average profit — discounting beyond 20% destroys value
4. **YoY growth:** Consistent 15–20% revenue growth across regions over the dataset period
5. **Customer segments:** Corporate segment has the highest avg order value; Consumer segment drives the most volume

---

## How to Run

### SQL
1. Load the Superstore dataset into MySQL/PostgreSQL
2. Run `queries.sql` sequentially — each query is independent
3. Export results as CSV for Tableau import

### Tableau
1. Connect Tableau to the exported CSVs or directly to your database
2. Use Query 8 (Dashboard View) as the primary data source
3. Build charts using the dimensions: region, segment, category, yr, mo

---

## File Structure

```
global-sales-dashboard/
├── queries.sql       # All SQL analyses
└── README.md         # This file
```

---

## Skills Demonstrated

- **SQL:** CTEs, window functions, JOINs, aggregations, CASE statements, date functions
- **Analytics:** Profitability analysis, cohort segmentation, time-series trends, YoY growth
- **Visualisation:** Multi-view Tableau dashboard with filters and drill-downs
- **Business thinking:** Discount elasticity, segment prioritisation, regional benchmarking
