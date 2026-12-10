--8. Audit 50 Paket, "Delivered" dengan tanggal yang hilang

-- Mengecheck status terakhir pada data status_history
-- Hasil: total baris ada 4000
with data_history as (
 select *
 from (
   select
    shipment_id,
    status,
    update_timestamp,
    location,
    row_number () over(
      partition by shipment_id
      order by update_timestamp desc
    ) as nomor
  from `dataset_logistik_kirim_laju.status_history_kirim_laju`
  order by shipment_id
  )
 where nomor = 1
)

-- Setelah berhasil di check, buat table CTE di atas

select 
  sh.shipment_id,
  sh.status,
  sh.pickup_date,
  sh.estimated_delivery,
  sh.actual_delivery,
  sh.total_cost_idr,
  his.update_timestamp as last_update,
  his.status as new_status,
  his.location as last_location
from `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
left join data_history as his
  on sh.shipment_id = his.shipment_id
where sh.status = 'delivered' and sh.actual_delivery is null






