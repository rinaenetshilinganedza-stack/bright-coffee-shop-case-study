# Data cleaning notes

The brief refers to `Bright Coffee Shop Sales.csv`. The source supplied in the project is named `Source File.csv`. I kept it unchanged. The validated copy is `cleaned_sales.csv`, with all rows and columns in their original order.

## Checks and decisions

| Check | Finding and decision |
| --- | --- |
| File structure | The header contains 16 expected fields. All 116,299 data rows have 16 fields. |
| Missing values | Zero empty or whitespace-only cells and no text missing-value codes such as NA, N/A or NULL. No values needed filling. |
| Duplicates | Zero exact duplicates. The date, hour, store and product detail combination is also unique in every row. No rows dropped. |
| Date coverage | All 181 dates from 2023-01-01 to 2023-06-30 occur, and all three stores have sales on each date. There are 543 store-date combinations. |
| Calendar labels | Every day of month, month name, month ID and weekday name agrees with `PURCHASE_DATE`. Saturdays and Sundays are Weekend, and Mondays through Fridays are Weekday. No mismatches. |
| Hour and bucket | Hours run from 6 to 20. Every hour maps to its source time bucket. The first four buckets start at 6, 9, 12 and 16 respectively. Hour 20 is Night. No hours or buckets changed. |
| Text labels | Trimmed the trailing space in `Scottish Cream Scone ` in **1,575 rows**. This SKU still has **9,596** revenue and **1,952 items**. No other surrounding or repeated whitespace and no competing labels that differed by case or whitespace. |
| Product hierarchy | Each of the 80 product details maps to one type and category. Each of the 29 types maps to one of the 9 categories. Kept distinct sizes and products, including Dark chocolate and Dark chocolate Lg. |
| Numeric ranges | Revenue ranges from 1 to 720 and items per row from 1 to 10. No negative or zero values. Both source count fields are 1 throughout. |
| Outliers | Used the 1.5 × interquartile range rule as a check only. The revenue upper fence was 15.50, with 3,808 rows above it. The item count quartiles were both 1, so the upper fence was 1 and 26,021 multi-item rows were flagged. Zero rows fell below either lower fence. No values changed on that basis. |
| Totals | Source and validated output both have 116,299 rows, 16 columns, 712,826 revenue and 149,116 items sold. No discrepancy with the preliminary counts or amounts. |

The only value edit was trimming the one product label. No rows or columns were added or removed. The CSV keeps ISO dates, English source labels, 24-hour integer hours and the original numeric text. CSV files store characters, so each tool still needs to assign the types below at import.

### Items to verify with store records

- **Civet Cat:** 169 rows imply revenue per item of 45, and nine imply 360. All nine higher-rate rows are from Hell's Kitchen and together account for **3,600** revenue across **10 items**. The largest row is **720 for two items** at 9 a.m. on 17 January. The higher rate recurs on several dates. Without till records or a product price list, retain the recorded amounts. Ask the store whether price, pack size or data entry explains the difference.
- **Chocolate Croissant:** The largest quantity is **10 items with 38 revenue** at 8 a.m. on 13 May at Hell's Kitchen. Other Chocolate Croissant rows include eight items with 30 revenue. These are hourly product-level counts and the high quantities are plausible. Keep them.
- **Opening-hour coverage:** No 6 a.m. or 8 p.m. rows appear at Astoria. Hell's Kitchen and Lower Manhattan record 8 p.m. sales on only some dates. These gaps do not show whether a store was open.

## Column validation and import types

| Column | Type | Observed values |
| --- | --- | --- |
| `PURCHASE_DATE` | Date | 181 dates, 2023-01-01 through 2023-06-30 |
| `DAY_OF_MONTH` | Whole number | 1–31 |
| `NAME_OF_MONTH` | Text | Jan through Jun |
| `MONTH_ID` | Whole-number sort key | 2301–2306, using YYMM |
| `DAY_NAME` | Text | Mon, Tue, Wed, Thu, Fri, Sat, Sun |
| `DAY_CLASSIFICATION` | Text | Weekday, Weekend |
| `HOUR_OF_DAY` | Whole number | 6–20, using the hour's start |
| `TIME_BUCKETS` | Text | Early Morning, Morning, Afternoon, Evening and Night. Source labels include their hour ranges. |
| `TOTAL_REVENUE` | Numeric with up to two decimal places | 1–720. All source amounts happen to be whole numbers. Currency is unspecified. |
| `NUMBER_OF_SALES` | Whole number | 1–10, counting items |
| `STORES` | Whole number | Always 1. For the number of stores, count distinct `STORE_LOCATION` values. |
| `NUMBER_OF_DIFFERENT_PRODUCTS` | Whole number | Always 1. Count distinct products using `PRODUCT_DETAIL`. |
| `PRODUCT_CATEGORY` | Text | 9 labels |
| `PRODUCT_DETAIL` | Text | 80 labels after the trim |
| `PRODUCT_TYPE` | Text | 29 labels |
| `STORE_LOCATION` | Text | Astoria, Hell's Kitchen and Lower Manhattan |

## Reproduce the check

Run `python analysis.py` with Python 3.10 or later. The script reads the original CSV from its own folder and rebuilds the validated CSV and JSON using only Python's standard library. It checks the preliminary counts before calculating the results. Every aggregate table is checked against the overall revenue, items and row counts.

Source SHA-256: `c359c7a1e0d2c4eb0d0e263e79c49e140e2b68e27507dc87090391ac2eadec94`.

See `quality` in [MASTER_METRICS.json](MASTER_METRICS.json) for the column profiles, label frequencies, row-level examples, outlier counts and cleaning record.
