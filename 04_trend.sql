SELECT order_date,COUNT(*) delivered_orders,
ROUND(100.0*SUM(delivery_minutes<=10)/COUNT(*),2) compliance_pct
FROM orders WHERE status='Delivered' GROUP BY order_date ORDER BY order_date;
