--5. Mengukur SLA per pelayanan, On-Time atau Terlambat

-- with data_late as(
--   select
--     shipment_id as id,
--     --Selisih hari (Jika positif = terlambat)
--     DATE_DIFF(actual_delivery, estimated_delivery, DAY) as delay_day,
--     case
--       when delay_day > 1 then 'Terlambat'
--       when delay_day < 1 then 'On-Time'
--     end as late_status
--   from `dataset_logistik_kirim_laju.shipments_kirim_laju`
-- )

select
  service_type,
  countif(actual_delivery <= estimated_delivery) as on_time,
  countif(actual_delivery > estimated_delivery) as late,
  count(*) as total_ontime_late,
  --presentase ontome dan late 
  round(countif(actual_delivery <= estimated_delivery) / count(*) * 100,1) as pct_on_time,
  round(countif(actual_delivery > estimated_delivery) / count(*) * 100,1) as pct_late,
  --Jumlah hari terlambat
  round(
    avg(
      if(
        actual_delivery > estimated_delivery,
        date_diff(actual_delivery, estimated_delivery, 
        DAY), 
      NULL)
      ),
    1) as avg_late_day
from `dataset_logistik_kirim_laju.shipments_kirim_laju`
where actual_delivery is not null
group by service_type
order by pct_on_time desc

-- SELECT
--   service_type,
--   DATE_DIFF(actual_delivery, estimated_delivery, DAY) AS hari_telat,
--   COUNT(*) AS jumlah
-- FROM `dataset_logistik_kirim_laju.merged_data`
-- WHERE actual_delivery > estimated_delivery
-- GROUP BY service_type, hari_telat
-- ORDER BY service_type, hari_telat;