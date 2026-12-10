
-- Layanan (Service) mana yang "paling laku, dan menyumbang revenue paling banyak"?
-- => Untuk menagmbil keputusan armada, tidak asal tebak
-- Layanan yang berstatus "delivered" saja yang dihitung revenuenya, sekitar 3200 order
-- Karena paket lost/retured tidak menghasilkan revenue.

SELECT 
  service_type,
  COUNT(*) AS total_order,
  --presentase total order
  ROUND(COUNT(*) / SUM(COUNT(*))  OVER() * 100,1) as pct_order,
  SUM(total_cost_idr) as revenue,
  --precentase revenue
  ROUND(SUM(total_cost_idr) / SUM(SUM(total_cost_idr)) OVER() * 100,1) as pct_revenue,
  --rata-rata ongkos kiriman per layanan
  ROUND(AVG(total_cost_idr)) AS avg_per_order
FROM `dataset_logistik_kirim_laju.shipments_kirim_laju`
WHERE status = 'delivered'
GROUP BY service_type
ORDER BY revenue DESC




