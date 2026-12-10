-- Tren Bulanan, Adakah lonjakan pada lebaran dan Harbolnas?

-- with data_month as (
--   select
--     date_trunc(pickup_date, month) as month,
--     --date_trunc(pickup_date, year) as year,
--     count(*) as total_order,
--     countif(status = 'delivered') as tot_order_delivered,
--     sum(if(status = 'delivered' , total_cost_idr, 0)) as revenue
--   from `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
--   --where status = 'delivered'
--   group by month
--   order by month
-- )

-- select
--   month,
--   total_order,
--   --presentase perubahan total order
--   round((total_order - lag(total_order) over(order by month)) 
--     / lag(total_order) over(order by month) * 100, 1) as pct_perubahan_tot_order,
--   tot_order_delivered,
--   revenue,
--   -- presentase perubahan revenue
--   round((revenue - lag(revenue) over(order by month)) 
--     / lag(revenue) over(order by month) * 100, 1) as pct_perubahan_revenue
-- from data_month
-- order by month

--7b. Indeks musiman: order tiap bulan dibanding rata-rata bulanan tahun itu
with data_month as (
  select
    date_trunc(pickup_date, month) as month,
    extract(year from pickup_date) as tahun,
    extract(month from pickup_date) as bulan_ke,
    count(*) as total_order
  from `dataset_logistik_kirim_laju.shipments_kirim_laju`
  group by month, tahun, bulan_ke
)

select
  month,
  total_order,
  round(avg(total_order) over (partition by tahun), 1) as rata2_tahun,
  round(total_order / avg(total_order) over (partition by tahun) * 100, 0) as indeks
from data_month
where bulan_ke in (3, 4, 5, 11, 12)
 and tahun in (2022, 2023, 2024)
order by month;

