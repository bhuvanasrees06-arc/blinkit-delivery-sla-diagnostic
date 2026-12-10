SELECT COUNT(*) orders FROM orders;
SELECT COUNT(*) stores FROM dark_stores;
SELECT status,COUNT(*) FROM orders GROUP BY status;
SELECT COUNT(*) invalid_delivered FROM orders WHERE status='Delivered' AND delivery_minutes IS NULL;
SELECT COUNT(*) invalid_cancelled FROM orders WHERE status='Cancelled' AND delivery_minutes IS NOT NULL;
