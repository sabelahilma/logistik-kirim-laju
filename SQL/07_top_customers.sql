--6. Siapa pelanggan yang paling bernilai?
--Menghitung top 10 customer dengan revenue tertinggi
--dan menghitung presentase customer, menyumbang berapa persen dari revenue
--Catatan: Hanya pada paket yang "delivered"

--Tipe Customer dan presentase revenue
--Untuk mengetahui revenue dari tipe customer bisnis atau individu
-- select
--   cus.customer_type as type_customer,
--   count(distinct cus.customer_id) as total_customer,
--   sum(sh.total_cost_idr) as revenue,
--   round(sum(sh.total_cost_idr) / sum(sum(total_cost_idr)) over () * 100, 1) as pct_revenue
-- from `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
-- left join `dataset_logistik_kirim_laju.customer_kirim_laju`as cus
--   on sh.customer_id = cus.customer_id
-- where sh.status = 'delivered'
-- group by type_customer
-- 

--Nama Customer dan presentase revenue
--Untuk mengetahui revenue dari nama customer dan presentase 

select
  cus.customer_id as cust_id,
  cus.name as customer_name,
  cus.customer_type as type_customer,
  count(*) as total_order,
  sum(sh.total_cost_idr) as revenue,
  --presentase revenue customer
  round(sum(sh.total_cost_idr) / sum(sum(total_cost_idr)) over () * 100 , 1) as pct_rev_cus
from `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
left join `dataset_logistik_kirim_laju.customer_kirim_laju`as cus
  on sh.customer_id = cus.customer_id
where sh.status = 'delivered'
group by cust_id, customer_name, type_customer
order by revenue desc
limit 10



