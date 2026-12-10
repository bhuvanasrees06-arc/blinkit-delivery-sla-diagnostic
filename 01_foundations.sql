SELECT COUNT(*) total_orders FROM orders;
SELECT status,COUNT(*) order_count FROM orders GROUP BY status;
SELECT COUNT(*) delivered_orders,SUM(delivery_minutes<=10) on_time_orders,
ROUND(100.0*SUM(delivery_minutes<=10)/COUNT(*),2) compliance_pct
FROM orders WHERE status='Delivered';
