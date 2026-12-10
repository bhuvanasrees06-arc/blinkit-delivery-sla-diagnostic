SELECT s.city,s.cluster,COUNT(*) delivered_orders,
SUM(o.delivery_minutes<=10) on_time_orders,
ROUND(100.0*SUM(o.delivery_minutes<=10)/COUNT(*),2) compliance_pct
FROM orders o JOIN dark_stores s USING(store_id)
WHERE o.status='Delivered' GROUP BY s.city,s.cluster ORDER BY compliance_pct;
