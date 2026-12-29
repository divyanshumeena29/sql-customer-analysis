# SQL Customer Analysis

Customer and sales analysis in SQL: which segments, regions and products
drive revenue, how many customers come back, and where orders are lost.

> **Sample data:** this is a practice database created for portfolio
> learning — 60 anonymised customers (`Customer 001`, …), 12 products and
> 240 orders (Jan–Nov 2026). It is not real customer or client data.

## Files

| File | What it is |
|---|---|
| [`schema.sql`](schema.sql) | Table design: `customers`, `products`, `orders`, `order_items` |
| [`sample_data.sql`](sample_data.sql) | The sample data (anonymised, generated for practice) |
| [`queries.sql`](queries.sql) | 9 business questions answered in SQL |
| [`insights.md`](insights.md) | Findings from running the queries, with the actual results |

## How to run

Tested with **SQLite** (free, no server needed):

```bash
sqlite3 customer_analysis.db < schema.sql
sqlite3 customer_analysis.db < sample_data.sql
sqlite3 customer_analysis.db < queries.sql
```

Or paste the three files, in that order, into any SQLite playground.
The schema also works in PostgreSQL/MySQL; only the month-grouping in
Q4 differs by database (noted in `queries.sql`).

## Business questions answered

1. Headline KPIs — completed orders, revenue, average order value
2. Which customer segment brings the most revenue (and revenue per customer)?
3. Revenue by region and top cities
4. Monthly revenue trend
5. Best-selling categories and products
6. Top 10 customers by lifetime spend
7. Repeat-customer rate
8. Cancellation / return share
9. Customers who signed up but never completed an order

Revenue counts **Completed orders only** throughout, so cancelled and
returned orders never inflate the numbers.

## Headline findings (sample data)

- **210 completed orders → ₹8,12,903 revenue**, average order value **₹3,871**.
- **Premium customers drive the business:** just 10 Premium customers with
  completed orders generated **₹3,66,222 (45% of revenue)** —
  ₹36,622 per customer vs ₹9,759 for Regular. Retention of this small
  group matters more than chasing volume.
- **South is the strongest region** (₹2,42,468); Hyderabad is the top city.
- **Electronics leads categories** (₹2,72,047); Jacket is the top product
  by revenue (₹1,12,284).
- **12.5% of orders never completed** (7.1% cancelled, 5.4% returned) —
  worth investigating before spending on new acquisition.

Full results, tables and caveats: [`insights.md`](insights.md).

## Skills demonstrated

Schema design with primary/foreign keys · multi-table `JOIN`s ·
`GROUP BY` aggregation · `CASE` expressions · CTEs · `LEFT JOIN`
anti-pattern (find customers with no orders) · writing queries that
answer a business question, not just return rows.
