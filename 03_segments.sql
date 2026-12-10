SELECT s.city,s.cluster,h.band,COUNT(*) delivered_orders,
ROUND(100.0*SUM(o.delivery_minutes<=10)/COUNT(*),2) compliance_pct
FROM orders o JOIN dark_stores s USING(store_id)
JOIN hour_bands h ON h.hour_text=substr(o.order_ts,12,2)
WHERE o.status='Delivered' GROUP BY s.city,s.cluster,h.band ORDER BY compliance_pct;
