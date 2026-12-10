# Kirim Laju Logistics: Delivery Performance Analysis
SQL Analysis of a courier company's shipments. The data consist of 4000 shipments form January 2022 - January 2025. Processing and Analyzing data using BigQuery and Looker Studio to create dashboards. The goal of this project is to answer practical bussines questions about services, routes, customers, delivery performance, and data quality. 

**Tools**: BigQuery (SLQ, CTEs, window functions, subquery), Looker Studio

**Dashboard**: [https://datastudio.google.com/s/rYIWf2Izb6Y]

<img width="818" height="446" alt="image" src="https://github.com/user-attachments/assets/ec6d2784-c436-45a8-840d-d4dec7b78530" />


## Dataset

Four tables, synthetic data for a fictional courier company.

| Table | Rows | Description |
| :--- | :---: | :--- |
| `customers` | 600 | 400 business and 200 individual customers |
| `routes` | 80 | Origin, destination, distance, SLA days, price per kg |
| `shipments` | 4,000 | Main orders (status, cost, pickup and delivery) |
| `status_history` | 12,747 | Status updates per shipment |

Shipment status: **3,200** delivered, **500** in_transit, **200** returned, **100** lost.





