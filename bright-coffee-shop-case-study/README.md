# Bright Coffee Shop sales case study

**Rinae Netshilinganedza, Junior Data Analyst**

This project looks at January to June 2023 sales from the three Bright Coffee Shop stores: Astoria, Hell's Kitchen and Lower Manhattan. It answers the CEO's questions about revenue and product performance. The dataset has 116,299 rows. In every tool, the full-period totals are **712,826 revenue** and **149,116 items sold**.

## Live links

| Deliverable | Link |
| --- | --- |
| Lovable website (findings and recommendations for the CEO) | https://bright-coffee-sales-review.lovable.app/ |
| Google Sheet (cleaning notes, summary tab, pivot table and chart) | https://docs.google.com/spreadsheets/d/1yEEOWmHvzpfQRp4z7hKePX_RuWGa4XfOUv1P8j6hrNw/edit?usp=sharing |
| Data Studio dashboard | https://datastudio.google.com/reporting/91137130-7d37-4b8b-8380-a8b24ce0ae07 |
| Canva presentation | https://canva.link/v9zf158qo81fml5 |
| Databricks dashboard (requires access to the Databricks workspace; see the screenshot below) | https://dbc-5047365e-af1c.cloud.databricks.com/dashboardsv3/01f1fc9cd9411936a79cbbdfa73e47c6/published/pages/sales_overview?o=7474648989852317 |

## Files in this folder

| Exercise | File | What it contains |
| --- | --- | --- |
| Microsoft Excel | [Rinae_Netshilinganedza_Excel.xlsx](Rinae_Netshilinganedza_Excel.xlsx) | Excel table, native PivotTables, month-on-month growth, dashboard with month, category and store slicers |
| Databricks | [Rinae_Netshilinganedza_Queries.sql](Rinae_Netshilinganedza_Queries.sql) | SQL for questions 1–6 with `GROUP BY`, `ORDER BY`, `CASE` and the `LAG` window function |
| Databricks | [databricks_dashboard_screenshot.png](databricks_dashboard_screenshot.png) | Published Databricks dashboard |
| Databricks | [databricks_dashboard_definition.lvdash.json](databricks_dashboard_definition.lvdash.json) | Exported dashboard definition |
| Power BI | [Rinae_Netshilinganedza_PowerBI.pbix](Rinae_Netshilinganedza_PowerBI.pbix) | Power Query cleaning, date table and relationship, DAX measures, KPI cards, charts and slicers |
| Power BI | [power_bi_dashboard_screenshot.png](power_bi_dashboard_screenshot.png) | Power BI dashboard |
| Canva | [Rinae_Netshilinganedza_Presentation.pdf](Rinae_Netshilinganedza_Presentation.pdf) | 10-slide Canva presentation for the CEO, exported as PDF (live link above) |
| Lovable | [lovable_website_screenshot.png](lovable_website_screenshot.png) | Published website for the CEO (live link above) |
| Excel | [excel_dashboard_screenshot.png](excel_dashboard_screenshot.png) | Excel dashboard |
| Data Studio | [data_studio_dashboard_screenshot.png](data_studio_dashboard_screenshot.png) | Data Studio dashboard |
| Google Sheets | [google_sheets_summary_screenshot.png](google_sheets_summary_screenshot.png) | Summary tab |
| Data cleaning | [DATA_CLEANING_NOTES.md](DATA_CLEANING_NOTES.md) | Checks for types, blanks, duplicates and unusual values, and the decisions made |

## Key results

- Total revenue was 712,826 from 149,116 items, an average of 4.78 per item.
- June revenue was 169,516, 103% higher than January's 83,484.
- Coffee (273,076) and tea (200,431) brought in 66.4% of revenue.
- The 8, 9 and 10 a.m. hours brought in 36.6% of revenue.
- Store revenue was close: Hell's Kitchen 241,244, Astoria 236,958 and Lower Manhattan 234,624.

## Recommendations

1. Add staff cover in the 8, 9 and 10 a.m. hours, when revenue peaks.
2. Offer a croissant with espresso drinks, and trial it at one store first.
3. Test packaged chocolate on a small counter display before deciding whether to keep it.

The Lovable website and the Canva presentation explain the evidence and how to measure each recommendation.
