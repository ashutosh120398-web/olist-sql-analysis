# E-Commerce Sales and Delivery Analysis (SQL)

SQL analysis of the Olist Brazilian e-commerce data to answer: how are sales trending, what sells, and how do late deliveries relate to customer reviews?

**Tools:** PostgreSQL (CTEs, joins, window functions), Python (charts)

## Key findings
- Revenue (item price, delivered orders) for Jan–Aug 2018 was R$7.22M, up 141% on Jan–Aug 2017
- November 2017 was the peak month (R$0.99M, +52% on October)
- The top 5 categories bring in about 40% of revenue; health and beauty leads (9.3%)
- 6.7% of reviewed delivered orders arrived late. Their average score was 2.27, against 4.29 for on-time orders
- 62% of late orders got 1–2 stars (scores averaged per order), against 9% of on-time orders
- Among states with 500+ orders, MA has the highest late rate (17.4%); SP has 4.5%
- Only 3.0% of customers ordered more than once

## Recommendations
1. Improve delivery in high-late states such as MA, CE, BA and RJ, and review their estimated dates.
2. Warn customers early when an order is likely to be late.
3. Test follow-up offers to bring first-time buyers back.

These are associations in historical data and do not prove that lateness alone caused the low scores.

![Monthly revenue](images/monthly_revenue.png)
![Top categories](images/top_categories.png)
![Review score](images/late_vs_review.png)
![Late by state](images/late_by_state.png)

## How to run
1. Download the [Olist dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) and put the CSV files in `data/`.
2. Create a database: `createdb olist`
3. From the project folder:
   `psql -d olist -f sql/01_schema.sql -f sql/02_load.sql -f sql/03_analysis.sql`

Note: `01_schema.sql` drops tables with these names first, so use a new database.

Query outputs are in `results/`. Data: Olist, published on Kaggle.
