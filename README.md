# Amazon Sales Analysis with SQL

> I took about 129,000 Amazon India fashion orders, loaded them into MySQL, and asked the questions a business would actually ask: *Where does the money come from? What sells? What gets cancelled?*

**Tools:** MySQL 8 · SQL (aggregations, subqueries, filtering, views)
**Data period:** 31 Mar 2022 – 29 Jun 2022
**Size:** 128,975 orders · 9 categories · 37 ship-to states

---

## Why I built this

I work as an accountant, so my days are spent making sure numbers add up and chasing the one entry that doesn't. This project points that same habit at sales data as I move into data analytics.

The first thing I noticed was that cancelled orders still carry an order value. If I had just summed the `amount` column, I would have reported money the business never received. So **every revenue figure in this project excludes cancelled orders.**

---

## How I defined "revenue"

| | Orders | Value (INR) |
|---|---|---|
| All orders | 128,975 | ₹78.59M (gross) |
| Cancelled orders | 18,332 | ₹6.92M (about 8.8% of gross) |
| **Orders used for analysis** | **110,643** | **₹71.67M (net)** |

Rule used in every query: `WHERE status <> 'Cancelled'`. The only exception is Question 4, which is about cancellations themselves.

---

## The data

One flat table, `amazon_sales`:

| Column | Meaning |
|---|---|
| `idx` | Row number |
| `order_date` | Order date, stored as text (dd-mm-yy) |
| `status` | Shipped, Cancelled, Returned, Pending... (13 values) |
| `category` | Set, kurta, Western Dress, Top, Saree... |
| `size` | S, M, L, XL, 3XL... |
| `qty` | Units in the order |
| `amount` | Order value in INR |
| `ship_state` | Delivery state (`ship-state` in the CSV, renamed so SQL doesn't choke on the hyphen) |

---

## The five questions

| # | Question | Query file |
|---|---|---|
| 1 | Which states generate the highest net revenue? | `queries/01_top_states_by_revenue.sql` |
| 2 | Which categories sold the most units? | `queries/02_top_categories_by_units.sql` |
| 3 | What share of net revenue does each category bring in? | `queries/03_category_revenue_share.sql` |
| 4 | Which categories have the most cancelled orders? | `queries/04_cancelled_orders_by_category.sql` |
| 5 | What sells best in West Bengal? | `queries/05_west_bengal_category_sales.sql` |

---

## What I found

**1. Three states carry the business.**
Maharashtra leads with about ₹12.2M net (roughly 17% of the total), then Karnataka (₹9.6M) and Telangana (₹6.3M). Those three alone make up about 39% of net revenue. Uttar Pradesh (₹6.2M) and Tamil Nadu (₹6.0M) round out the top five.

**2. Two categories are the whole story.**
*Set* and *kurta* sell nearly the same number of units (about 43,000 each) and together bring in roughly 77% of net revenue. *Set* alone is 49.85%, kurta 27.10%.

**3. The long tail is very thin.**
Only 9 categories exist, and Blouse, Bottom, Saree and Dupatta together add up to under 1% of revenue. Dupatta sold just 3 units.

| Category | Net revenue share |
|---|---|
| Set | 49.85% |
| kurta | 27.10% |
| Western Dress | 14.24% |
| Top | 6.84% |
| Ethnic Dress | 1.02% |
| Blouse | 0.58% |
| Bottom | 0.19% |
| Saree | 0.16% |
| Dupatta | ~0.00% |

**4. Cancellations follow the bestsellers.**
Set (7,337) and kurta (7,255) have the most cancelled orders, but that is mostly because they have the most orders. The cancellation *rate* tells a calmer story: every sizeable category sits between about 12% and 15%, so no category is unusually bad. About 14% of all orders are cancelled.

**5. West Bengal follows the national pattern.**
West Bengal ranks 8th among states, with about ₹3.2M net (roughly 4.5% of the total). Set (₹14.8 lakh) and kurta (₹10.2 lakh) are #1 and #2, followed by Western Dress (₹4.0 lakh), Top (₹2.4 lakh) and Ethnic Dress (₹31,000).

### What excluding cancellations changed
The rankings did not move: same top states, same top categories. What changed is the size of the numbers. Maharashtra drops from ₹13.3M to ₹12.2M, and total revenue drops by about ₹6.9M. If you only need the ranking, the shortcut works. If you need a figure to report, the shortcut overstates it.

---

## Data quality notes

- 33 rows have no `ship_state` (26 of them are non-cancelled orders and are left out of state-level results)
- 2,572 non-cancelled rows have `amount = 0`
- Category names are inconsistent in case (`kurta` is lowercase). It still groups correctly, but it is worth tidying
- Dates arrive as text in dd-mm-yy format, so I did not use them for trend analysis

---

## Run it yourself

1. In MySQL Workbench, create a database: `CREATE DATABASE amazon;`
2. Import `data/Amazon_sales_data.csv` into that database using the *Table Data Import Wizard* (right-click the `amazon` schema). Name the table `amazon_sales`.
3. Make sure the columns are named `idx`, `order_date`, `status`, `category`, `size`, `qty`, `amount` and `ship_state` (the CSV calls the last one `ship-state`, which SQL doesn't like because of the hyphen).
4. Run any file in `queries/` and compare with `results/`.

---

## Repo layout

```
amazon-sales-sql-analysis/
├── README.md
├── data/            # the CSV
├── queries/         # the 5 questions
└── results/         # screenshots of each query output
```

---

## What I'd do next

- Cancellation rate by **state** and **size**
- Month-over-month net revenue trend
- Return rates by category and size
- Rank categories within each state using window functions (`RANK() OVER`)
- A Power BI or Excel dashboard on top of these results

---

## About me

**Shubhankar Mondal**, Kolkata. Mechanical engineer by degree, accountant by profession, moving into data analytics.
[LinkedIn](https://www.linkedin.com/) · [GitHub](https://github.com/)
