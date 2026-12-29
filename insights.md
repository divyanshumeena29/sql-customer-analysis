# Insights — SQL Customer Analysis

Results from running [`queries.sql`](queries.sql) on the sample database
(60 anonymised customers, 12 products, 240 orders, Jan–Nov 2026).
**Sample/practice data only** — the patterns show the analysis method,
not a real market. Revenue = Completed orders only.

## 1. Headline KPIs

| Completed orders | Total revenue | Avg order value |
|---:|---:|---:|
| 210 | ₹8,12,903 | ₹3,871 |

## 2. Segment: a small Premium group carries revenue

| Segment | Customers* | Completed orders | Revenue | Revenue / customer |
|---|---:|---:|---:|---:|
| Premium | 10 | 96 | ₹3,66,222 | ₹36,622 |
| Regular | 33 | 85 | ₹3,22,052 | ₹9,759 |
| New | 12 | 29 | ₹1,24,629 | ₹10,386 |

\* Customers with at least one completed order.

**So what:** 10 Premium customers produce 45% of revenue, at ~3.8× the
revenue per customer of Regular. Losing a few Premium customers would hurt
more than losing many Regular ones — retention and service for this group
should come before broad acquisition spend. New customers already spend
slightly more per head than Regular, so converting New → Premium is the
growth lever to test.

## 3. Region and city

| Region | Completed orders | Revenue |
|---|---:|---:|
| South | 69 | ₹2,42,468 |
| West | 54 | ₹2,17,377 |
| East | 48 | ₹1,90,596 |
| North | 39 | ₹1,62,462 |

Top cities: Hyderabad (₹1,14,459), Ahmedabad (₹1,10,874),
Guwahati (₹1,06,515), Jaipur (₹1,02,472), Bengaluru (₹96,339).

**So what:** South leads, but no region is negligible — the gap between
first and last is ~1.5×, not 5×. Regional campaigns should be weighted,
not concentrated in one region.

## 4. Monthly trend

Revenue by month ranged from ₹54,962 (Feb) to **₹1,06,628 (Oct)** — the
strongest month, with 24 completed orders. There is no smooth growth line;
months jump up and down, which in real data would prompt a check for
campaigns, festivals or stock-outs behind each spike and dip before
forecasting.

## 5. Category and product

| Category | Units sold | Revenue |
|---|---:|---:|
| Electronics | 111 | ₹2,72,047 |
| Fashion | 104 | ₹2,08,977 |
| Home | 108 | ₹1,91,637 |
| Sports | 103 | ₹1,40,242 |

Top products by revenue: Jacket (₹1,12,284), Chair (₹1,09,526),
Smart Watch (₹1,01,034), Speaker (₹98,133 — most units of the top five),
Headphones (₹72,880).

**So what:** Electronics wins on value, not volume — units are similar
across categories, so price/mix drives the difference. Sports sells as
many units as Electronics but earns about half; a price or bundling test
there is worth trying.

## 6. Top customers

The top 10 customers are almost all Premium; the highest spender
(Customer 048, Jaipur) completed 16 orders worth ₹59,409. This confirms
the segment finding at individual level: revenue concentration is high,
so a simple "top customer" watchlist is a practical BA deliverable.

## 7. Repeat customers

55 customers completed at least one order; **46 of them (83.6%) ordered
more than once**. In real data a rate this high would be unusual and worth
validating — here it partly reflects the small sample. The method (CTE +
`CASE`) is the point; the number itself should not be quoted as a market
benchmark.

## 8. Lost orders

| Status | Orders | Share |
|---|---:|---:|
| Completed | 210 | 87.5% |
| Cancelled | 17 | 7.1% |
| Returned | 13 | 5.4% |

**So what:** 1 in 8 orders never becomes revenue. Before buying more
traffic, find why orders cancel/return (price, delivery time, product
quality) — recovering even half of them is cheaper than new acquisition.

## 9. Signed up, never ordered

5 of 60 customers never completed an order. In a real business this list
is the first re-engagement audience — and a check on whether onboarding
or first-order offers are working.

## Caveats

- Sample data, small size, generated patterns — findings demonstrate
  method, not market truth.
- No cost data in this schema, so profit/margin analysis isn't possible
  here (the Excel dashboard project covers margin).
- Next steps: add cost → margin by segment; cohort analysis by signup
  month; rebuild the headline KPIs as a Power BI dashboard.
