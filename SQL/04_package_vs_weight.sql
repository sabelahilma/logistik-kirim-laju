--3. Cek kecocokan data, Berati paket vs kategori.

select 
  package_type,
  COUNT(*) AS jumlah,
  ROUND(MIN(weight_kg), 1) AS min_weight,
  ROUND(APPROX_QUANTILES(weight_kg, 100)[OFFSET(50)], 1) AS median_weight,
  ROUND(AVG(weight_kg), 1) AS avg_weight,
  ROUND(MAX(weight_kg), 1) AS max_weight
from `dataset_logistik_kirim_laju.shipments_kirim_laju`
group by package_type
order by avg_weight


