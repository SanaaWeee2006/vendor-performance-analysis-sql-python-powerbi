# Vendor Performance Analysis 

_Analyzing vendor efficiency and profitability to support strategic purchasing and inventory decisions using SQL and Python._

---

## OVERVIEW

This project evaluates vendor performance and retail inventory dynamics to drive strategic insights for purchasing, pricing and inventory optimization. A complete data pipeline was built using SQL for ETL, Python for analysis and hypothesis testing.

---
## BUSINESS PROBLEM

Effective inventory and sales management are critical in the retail sector. This project aims to:
- Identify underperforming brands needing pricing or promotional adjustments
- Determine vendor contributions to sales and profits
- Analyze the cost-benefit of bulk purchasing
- Investigate inventory turnover ineffectiveness
- Statistically validate differences in vendor profitability

---
## DATASET

Dataset link: https://www.kaggle.com/datasets/harshmadhavan/vendor-performance-analysis?select=begin_inventory.csv

---
## PROJECT STRUCTURE

```
vendor-performance-analysis/
│
├── README.md
├── .gitignore
├── Vendor Performance Report.pdf
│
├── ingestion_db.py
│   └── Ingests CSV files into the database
│
├── get_vendor_summary.py
│   └── Generates a vendor summary table for analysis
│
├── exploratory_data_analysis.ipynb
│   └── Exploratory data analysis and visualizations
│
└── vendor_performance_analysis.ipynb
    └── Vendor performance analysis
```

---
## DATA CLEANING & PREPARATION

- Removed transactions with:
  - Gross Profit <= 0
  - Profit Margin <= 0
  - Sales Quantity = 0
- Created summary tables with vendor-level metrics
- Converted data types, handles outliers, merged lookup tables

---
## EXPLORATORY DATA ANALYSIS

**Negative or Zero Values Detected:**
- Gross Profit: Min -52,00.78 (loss making sales)
- Profit Margin: Min -inf (sales at zero or below cost)
- Unsold Inventory: Indicating slow-moving stock

**Outliers Identified:**
- High Freight Costs (upto 257K)
- Large Purchase/Actual Prices

**Correlation Analysis:**
- Weak between Purchases Price & Profit
- Strong between Purchase Qty & Sales Qty
- Negative between Profit Margin & Sales Price

---
## KEY FINDINGS

1. **Brands for Promotions:** 198 brands with low sales but high profit margins
2. **Top Vendors:** Top 10 Vendors contribute approximately 65% of purchases. **This possess risk of over-reliance**
3. **Bulk Purchasing Impact:** Vendors buying in bulk get the lowest Unit purchase price, hence reducing cost per unit.
4. **Inventory Turnover:** $2.71M worth of unsold inventory
5. **Vendor Profitability:**
       - High Profit Vendors: Mean Margin = 31.17%
       - Low Profit vendors: Mean Margin = 41.55%
6. **Hypotheseis Testing:** Statistically significant difference in profit margins. **This highlights the need to diversify vendor strategies.**

---
## DASHBOARD

dashboard link: https://github.com/SanaaWeee2006/vendor-performance-analysis-sql-python/blob/main/vendor_performance_analysis_dashboard.pbix <br>
image - https://github.com/SanaaWeee2006/vendor-performance-analysis-sql-python/blob/main/dashboard.png

---
## RECOMMENDATIONS

- Diversify vendor base to reduce risk
- Optimize bulk order strategies
- Reprice slow-moving, high-margin brands
- clear unsold inventory strategically

---
<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

Author: Sana Perween

Email: [per.sana.21@gmail.com] <br>
LinkedIn: [www.linkedin.com/in/30sana] 
