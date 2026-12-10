--2. Berapa banyak paket yang hilang atau returned?

SELECT
  status,
  COUNT(*) as total_order,
  round(count(*) / sum(count(*)) over () * 100, 1) as pct_total_order,
  sum(total_cost_idr) as revenue
FROM `dataset_logistik_kirim_laju.shipments_kirim_laju`
GROUP BY status
ORDER BY total_order DESC