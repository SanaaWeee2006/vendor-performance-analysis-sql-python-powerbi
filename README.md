# Vendor Performance Analysis 

_Analyzing vendor efficiency and profitability to support strategic purchasing and inventory decisions using SQL and Python._

---
## BUSINESS PROBLEM

Effective inventory and sales management are critical for optimizing profitability 
in the retail and wholesale industry. Companies need to ensure that they are not 
incurring losses due to inefficient pricing, poor inventory turnover, or vendor 
dependency. 

## OBJECTIVE

- Identify underperforming brands that require promotional or pricing 
adjustments. 
- Determine top vendors contributing to sales and gross profit. 
- Analyze the impact of bulk purchasing on unit costs. 
- Assess inventory turnover to reduce holding costs and improve efficiency. 
- Investigate the profitability variance between high-performing and low
performing vendors. 

---
## DATASET

Dataset link: https://www.kaggle.com/datasets/harshmadhavan/vendor-performance-analysis?select=begin_inventory.csv

---
## PROJECT STRUCTURE

```
Vendor-Perfroamnce-Analysis/
│
├── data/
│   └── dataset/
│
├── scripts/
│   ├── 01_database_Creation.sql
│   ├── 02_raw_load.sql
│   └── 03_data_Cleaning_&_preparation.sql
│
├── analysis.ipynb
│
├── Figures/
│   ├── 1_distribution_plot.png
│   ├── 2_boxplots.png
│   ├── 3_top_10_vendors.png
│   ├── 4_heatmap.png
│   ├── 5_brands_for_promotional_pricing_adjustments.png
│   ├── 6_top_vendors_&_brands.png
│   ├── 7_top_10_vendors_contribution.png
│   ├── 8_bulk_purchasing_&_unit_price.png
│   └── 9_confidence_interval.png
│
├── Outputs/
│   ├── 1_vendors.csv
│   ├── 2_products.csv
│   ├── 3_brands_for_adjustments.csv
│   ├── 4_vendor_performance.csv
│   ├── 5_top_vendors_contribution.csv
│   ├── 6_unit_price_per_order_size.csv
│   ├── 7_stock_turnover.csv
│   └── 8_inventory_per_vendor.csv
│
├── dashboard/
│   ├── dashboard.pbix
│   └── screenshot.png
│
└── README.md
```

---
## DATA CLEANING & PREPARATION

- Cleaned raw tables in SQL, handled inconsistent casings, whitespaces, duplicates, inconsistent data types, outliers.
- Created summary tables with vendor-level metrics
- Removed transactions with:
  - Gross Profit <= 0
  - Profit Margin <= 0
  - Sales Quantity = 0
- Created cleaned vendor-level aggregated table in SQL Server and used it in Python to perform analysis.

---
## KEY FINDINGS

1. **Statistical Analysis:**
   
![boxplot](Figures/2_boxplots.png)

  - Freight Cost: Huge variation from 0.09 to 257,032 suggests logistics inefficiencies or bulk shipments.
  - Stock Turnover: Ranges from 0 to 274.5 indicating that some products sell extremely fast while others remain in stock indefinitely. Value more than 1 indicates that sold quantity for that product is higher than purchased quantity due to either sales are being fulfilled from older stock.

2. **Reliance on top 10 vendors:**

| Top 10 Vendors | Top 10 vendor's purchase contribution |
| --- | --- |
| ![Top vendors](Figures/3_top_10_vendors.png) | ![Top 10 vendors contribution](Figures/7_top_10_vendors_contribution.png)

The top 10 vendors contribute approximately 65% of total purchases. This over
reliance on a few vendors may introduce risks such as supply chain disruptions, 
indicating a need for diversification. 

[Vendors](Outputs/1_vendors.csv)  [Vendors Purchase Contribution](Outputs/5_top_vendors_contribution.csv)

3. **Brands Performance:**

198 brands exhibit lower sales but higher profit margins, which could benefit 
from targeted marketing, promotions, or price optimizations to increase volume 
without compromising profitability. 
[Brands with lower sales but higher profit margin](Outputs/3_brands_for_adjustments.csv)

4. **Impact of Bulk Purchasing on cost savings:**

| Order Size | Unit Purchase Price |
| --- | --- |
| Small | $39.06 |
| Medium | $15.48 |
| Large | $ 10.78 |

[Unit Price Per Order Size](Outputs/6_unit_price_per_order_size.csv)

![Impact of bulk purchasing on unit price](Figures/8_bulk_purchasing_&_unit_price.png)

- Vendors buying in large quantities recieve 72% lower unit cost ($10.78). The price difference between small and large order is substantial. Bulk pricing strategies can encourage vendors to purchase in large volumes. This can increase total sales.
- Bulk pricing strategies should also focus on maintaining profitabilty over discounts offered on bulk purchase. Lower unit cost without maintaining profits would lead to losses.

5. **Vendors with Low Inventory Turnover:**

Total Unsold Inventory Capital: $2.71M

| Vendor Name | Stock Turnover |
| --- | --- |
| ALISA CARR BEVERAGES |	0.62 |
| HIGHLAND WINE MERCHANTS LLC | 0.71 |
| PARK STREET IMPORTS LLC |	0.75 |
| Circa Wines	| 0.75 |
| KLIN SPIRITS LLC |	0.76 |
| Dunn Wine Brokers	| 0.76 |
| CENTEUR IMPORTS LLC	| 0.77 |
| SMOKY QUARTZ DISTILLERY LLC	| 0.78 |
| TAMWORTH DISTILLING	| 0.8 |
| THE IMPORTED GRAPE LLC	| 0.80 |
| WALPOLE MTN VIEW WINERY	| 0.82 |

![Stock Turnover](Outputs/7_stockturnover.csv)

6. **Profit Margin Comparison: High vs. Low Performing vendors:**

- Top vendors Profit Margin (95% CI): (30.74), (31.61), Mean: 31.18 
- Low vendors Profit Margin (95% CI): (40.50), (42.64), Mean: 41.57

![Profit Margin's](Figures/9_confidence_interval.png)

- Low-performing vendors maintain higher margins but struggle with sales volumes. Company should investigate for potential pricing inefficiencies and market reach and promotional activities. Imporove marketing efforts and enhance distribution networks.
- High-performing vendors have lower profit margins. The team should test by adjusting pricing, reducing operational costs. 

---
## RECOMMENDATIONS

- Re-evaluate pricing for low-sales, high-margin brands to boost sales volume without sacrificing profitability. 
- Diversify vendor partnerships to reduce dependency on a few suppliers and mitigate supply chain risks.
- Leverage bulk purchasing advantages to maintain competitive pricing while maintaining satisfactory profit margins. 
- Enhance marketing & distribution strategirs for low-performing vendors to drive higher sales volumes without compromising profit margins.

---
Author: Sana Perween

Email: [per.sana.21@gmail.com] <br>
LinkedIn: [www.linkedin.com/in/30sana] 
