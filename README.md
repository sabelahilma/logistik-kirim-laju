# Kirim Laju Logistics: Delivery Performance Analysis
SQL Analysis of a courier company's shipments. The data consist of 4000 shipments form January 2022 - January 2025. Processing and Analyzing data using BigQuery and Looker Studio to create dashboards. The goal of this project is to answer practical bussines questions about services, routes, customers, delivery performance, and data quality. 

**Tools**: BigQuery (SLQ, CTEs, window functions, subquery), Looker Studio

**Dashboard**: [https://datastudio.google.com/s/rYIWf2Izb6Y]

<img width="818" height="446" alt="image" src="https://github.com/user-attachments/assets/ec6d2784-c436-45a8-840d-d4dec7b78530" />

---
## Dataset

Four tables, synthetic data for a fictional courier company.

| Table | Rows | Description |
| :--- | :---: | :--- |
| `customers` | 600 | 400 business and 200 individual customers |
| `routes` | 80 | Origin, destination, distance, SLA days, price per kg |
| `shipments` | 4,000 | Main orders (status, cost, pickup and delivery) |
| `status_history` | 12,747 | Status updates per shipment |

Shipment status: **3,200** delivered, **500** in_transit, **200** returned, **100** lost.

## Definitions used
- **Revenue** = `total_cost_idr` of shipments with status `delivered` only **IDR 1,400,687,775**
- **On-time** =  `actual_delivery <= estimated_delivery`. Only shipments with an `actual_delivery` date are evaluated (3,150 shupments)
- **Lost/returned rate** = lost + returned shipments divided by all 4,000 shipments.
---
---
## Business Question and key finding
**1. Which service sells the most and brings the most revenue?**

**Regular** dominates volume, but **express** and **same-day** carry the value

<img width="803" height="105" alt="image" src="https://github.com/user-attachments/assets/ae206925-493f-4a1a-82e9-00fad17addab" />

Regular is 60.6% of shipments but only 39.1% of revenue. Same-day earns about 3.2x more per shipment than regular.

**Note**: Revenue is not profit. operating cost per service is not in the data, so this does not prove same-day is the most profitable.

---
**2. How many packages are lost or returned?**

<img width="574" height="125" alt="image" src="https://github.com/user-attachments/assets/a7e37517-c5e8-4c71-827c-eaccae59cffc" />

300 of 4,000 shipments (7.5%) are lost and returned. Lost, 100 shipments (2.3%). Returned, 200 shipments (5%). Their order value is IDR 130.5 million, about 9.3% of delivered revenue. Another 500 shipments are still in transit. 

---
**3. Do package types match the data?**

**No**. Package weight does not differ by the package type. Every category ranges up to 50 kg and averages 24 to 26 kg, including documents package.

<img width="803" height="151" alt="image" src="https://github.com/user-attachments/assets/4713d23a-934f-4dc8-8f05-5578c4ae4d72" />

The category maybe based on the dimensions, but the dataset has no dimensions data so this cannot be verified. Recommendation: validate weight limits per category and record dimensions for further data.  

---
**4. Which routes generate the most revenue?**

<img width="862" height="271" alt="image" src="https://github.com/user-attachments/assets/ac24ab57-b1e0-4d20-846c-9559130934c8" />

The revenue is spread widely. The top route is Surabaya-Medan, with revenue IDR 37.3 million (2.7%). Followed by Jakarta-Medan (2.2%) and Jakarta-Denpasar (2.1%). The top of 80 routes make up roughly 10 to 20% of revenue. The top routes are two types: long-distance with high value per shipments, and mid-distance with high volume. 

---
**5. SLA: on-time or late, per service?**

Only 45.5% of evaluated shipments (1,432 of 3,150) arrive on time. No service reaches 50%.

<img width="908" height="104" alt="image" src="https://github.com/user-attachments/assets/25dd00e2-57c0-4fa7-a131-2bad84799fba" />

The same-day service reach 56.6% of late. This needs to be evaluated because the same-day service (the most expensive service) which ought to be on time actually has the highest percentage of delays.

Recommendation: Evaluate the same-day service.

---
**6. Who is the most valuable customer?**

<img width="932" height="267" alt="image" src="https://github.com/user-attachments/assets/93fd949a-13cb-4805-9234-de52e5019eb8" />

Revenue is spread across the customers. The top customers (`customer_id`: CUS0308, `customer_name`: UD Anugerah Mulia Sentosa) brings IDR 8.5 million (0.6% of revenue), and all top 10 brings 5% of revenue. 

The top 10 has 6 business and 4 individual customers. Business customers brings 65.4% of revenue and individual 34.6%. It close to their share of total customers, about 67% business and 33% individual customers. 

---
**7. Monthly trend. spikes at Lebaran and Harbolnas?**

**No seasonal spike**












