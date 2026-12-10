--4. Rute mana yang Paling banyak menghasilkan revenue?

select
  sh.route_id,
  concat(rt.origin_city, ' - ', rt.destination_city) as route,
  rt.distance_km, 
  count(*) total_order,
  sum(sh.total_cost_idr) as revenue,
  round(sum(sh.total_cost_idr) / sum(sum(sh.total_cost_idr)) over () * 100, 1) as pct_revenue
from `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
left join `dataset_logistik_kirim_laju.routes_kirim_laju` as rt
  on sh.route_id = rt.route_id
where sh.status = 'delivered'
group by sh.route_id, route, rt.distance_km
order by revenue desc
limit 10