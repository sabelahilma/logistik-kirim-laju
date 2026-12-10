/*
1. Layanan (Service) mana yang paling laku, dan menyumbang revenue paling banyak?
    => Untuk menagmbil keputusan armada, tidak asal tebak
--2. Berapa banyak paket yang hilang atau returned?
--3. Cek kecocokan data, Berati paket vs kategori.
--4. Rute mana yang Paling banyak menghasilkan revenue?
--5. Mengukur SLA per pelayanan, On-Time atau Terlambat
--6. Siapa pelanggan yang paling bernilai?
--7. Tren Bulanan, Adakah lonjakan pada lebaran dan Harbolnas?
--8. Audit 50 Paket, "Delivered" dengan tanggal yang hilang
--9. Rute mana yang rugi, mana rute yang harus dinaikkan harganya, atau ditutup?
--10. Buatkan delivery Performance Dashboard
*/

-- Combined All Data from customer.csv, 
CREATE OR REPLACE VIEW `dataset_logistik_kirim_laju.merged_data` AS
SELECT
    sh.shipment_id,
    sh.customer_id,
    sh.route_id,
    cus.name as customer_name,
    cus.customer_type,
    sh.package_type,
    sh.service_type,
    sh.weight_kg,
    sh.total_cost_idr,
    rt.origin_city,
    rt.destination_city,
    CONCAT(rt.origin_city, ' - ', rt.destination_city) as route_name,
    rt.distance_km,
    sh.status,
    sh.estimated_delivery,
    sh.actual_delivery,
    sh.pickup_date,
    DATE_TRUNC(sh.pickup_date, MONTH) as pickup_month,

    --Selisih hari (Jika positif = terlambat)
    DATE_DIFF(sh.actual_delivery, sh.estimated_delivery, DAY) as delay_day,

    -- Label SLA delivery
    CASE 
        WHEN sh.actual_delivery IS NULL THEN NULL
        WHEN sh.actual_delivery <= sh.estimated_delivery THEN 'On-Time'
        ELSE 'Late'
    END AS sla_status,

    -- Paket bermasalah True(Lost and Retured) or False(Delivered and In_Transit)
    sh.status IN ('lost', 'returned') as is_lost_or_returned,

    -- Paket anomali ketika status = delivered, namun actual_delivery is null
    (sh.status = 'delivered' AND sh.actual_delivery IS NULL) AS data_anomali,

FROM `dataset_logistik_kirim_laju.shipments_kirim_laju` as sh
LEFT JOIN `dataset_logistik_kirim_laju.customer_kirim_laju` as cus
    ON sh.customer_id = cus.customer_id
LEFT JOIN `dataset_logistik_kirim_laju.routes_kirim_laju` as rt
    ON sh.route_id = rt.route_id
















