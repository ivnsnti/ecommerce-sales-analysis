# E-commerce Sales Analysis (2010–2011)

##  Project Overview
This project analyzes transactional data from a UK-based e-commerce company between 2010 and 2011. The goal was to clean the data, model it for analysis, and extract key business insights using Python, SQL, and Power BI.

---

##  Objectives
- Clean and prepare raw transactional data
- Identify and analyze product returns
- Calculate key revenue metrics
- Build a relational data model for SQL analysis
- Create a dashboard to communicate business insights

---

##  Tools Used
- Python (Pandas, NumPy)
- SQL (PostgreSQL)
- Power BI

---

##  Data Cleaning (Python)
Key steps included:
- Removing invalid records (negative prices, zero-value transactions)
- Identifying returns using negative quantities and cancellation invoices
- Handling missing values (CustomerID)
- Creating new features:
  - Revenue
  - is_return flag

---

##  Data Modeling (SQL)
The dataset was transformed into a relational model:

- `orders`
- `order_items`
- `products`
- `customers`

This allowed more advanced analysis using joins.

---

##  SQL Analysis
Some of the key queries performed:

### Revenue by Country
```sql
SELECT o.country, SUM(oi.revenue) AS total_revenue
	FROM orders o
		JOIN order_items oi
		ON o.invoice_no = oi.invoice_no
	GROUP BY o.country
	ORDER BY total_revenue DESC;

### Top Products by Revenue
SELECT pr.stock_code, SUM(oi.revenue) AS total_revenue, pr.description
FROM products pr
	JOIN order_items oi
	ON pr.stock_code = oi.stock_code
GROUP BY pr.stock_code
ORDER BY total_revenue DESC
LIMIT 5;
```
---

## Dashboard (Power BI)

The dashboard highlights key business metrics:

- Total Revenue: £9.77M
- Gross Revenue: £10.67M
- Revenue Lost (Returns): £896K
- Return Rate: 8.4%
- Total Orders: 24K

### Dashboard Preview

![Dashboard](images/dashboard.png)

### Key Insight

1.   **Revenue vs Returns**

      Returns represent ~2% of sold quantity but ~8.4% of revenue, indicating a disproportionate financial impact.
2.   **November**

      November generated the highest revenue while maintaining a relatively low level of returns.

3.    **Return concentration**

      Returns were not evenly distributed throughout the year, with January and December showing notably higher return levels.

These patterns suggest that further analysis should focus on the products and periods driving returns and their financial impact.
