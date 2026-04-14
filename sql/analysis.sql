-- Revenue per country
SELECT o.country, SUM(oi.revenue) AS total_revenue
	FROM orders o
		JOIN order_items oi
		ON o.invoice_no = oi.invoice_no
	GROUP BY o.country
	ORDER BY total_revenue DESC;

-- Top Productos
SELECT pr.stock_code, SUM(oi.revenue) AS total_revenue, pr.description
	FROM products pr
	JOIN order_items oi
	ON pr.stock_code = oi.stock_code
	GROUP BY pr.stock_code
	ORDER BY total_revenue DESC
	LIMIT 5;

-- Monthly Revenue
SELECT 
    DATE_TRUNC('month', o.invoice_date) AS month,
    SUM(oi.revenue) AS revenue
FROM orders o
JOIN order_items oi ON o.invoice_no = oi.invoice_no
GROUP BY month
ORDER BY month;

-- Top Customers 
SELECT o.customer_id, SUM(oi.revenue) AS total_revenue
	FROM orders o
	JOIN order_items oi
	ON o.invoice_no = oi.invoice_no
	GROUP BY o.customer_id
	ORDER BY total_revenue DESC;