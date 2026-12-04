# Amazon Sales Analysis with SQL

> I took about 129,000 Amazon India fashion orders, loaded them into MySQL, and asked the questions a business would actually ask: *Where does the money come from? What sells? What gets cancelled?*

**Tools:** MySQL 8 · SQL (aggregations, subqueries, filtering, views)
**Data period:** 31 Mar 2022 – 29 Jun 2022
**Size:** 128,975 orders · 9 categories · 37 ship-to states

---

## Why I built this

I work as an accountant, which means my days are spent making sure numbers add up and chasing the one entry that doesn't. This project is me pointing that same habit at sales data as I move into data analytics. Along the way the data surprised me, and that's the part I'm proudest of (see *"A catch I found"* below).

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
| 1 | Which state generated the highest revenue? | `queries/01_top_states_by_revenue.sql` |
| 2 | Which categories sold the most units? | `queries/02_top_categories_by_units.sql` |
| 3 | What share of total revenue does each category bring in? | `queries/03_category_revenue_share.sql` |
| 4 | Which categories have the most cancelled orders? | `queries/04_cancelled_orders_by_category.sql` |
| 5 | What sells best in West Bengal? | `queries/05_west_bengal_category_sales.sql` |

---

## What I found

**1. Maharashtra leads, and it isn't close.**
Roughly ₹1.33 crore in revenue, ahead of Karnataka (₹1.05 crore) and Telangana (₹69 lakh).

**2. Two categories carry the business.**
*Set* and *kurta* sell almost identical units (about 45,000 each) and together make up around 77% of revenue. *Set* alone is 49.88%.

**3. The long tail is very thin.**
There are only 9 categories, and Blouse, Bottom, Saree and Dupatta together add up to under 1% of revenue. Dupatta sold just 3 units.

**4. Cancellations follow the bestsellers.**
Set (7,337) and kurta (7,255) lead in cancelled orders, which is partly because they simply have the most orders. I checked the cancellation *rate* too (bonus query): every sizeable category sits between about 12% and 15%, so no category is unusually bad. The counts are high simply because the volume is.

**5. West Bengal follows the national pattern, with a twist.**
Set, kurta and Western Dress are the top three again. But Set beats kurta by a wider margin here (about ₹16.2 lakh vs ₹11.2 lakh) than the near-tie we see in national units.

### A catch I found
Cancelled orders still carry an `amount`: about ₹69 lakh, or roughly 8.8% of headline revenue. My core queries sum everything, so those revenue numbers include money that never came in. Removing cancelled orders trims Maharashtra from ₹1.33 crore to ₹1.22 crore. The ranking holds, but the totals shift. I kept the original queries as written and added a `net_amount` column in a cleaned view for a more honest version.

---

## Data quality notes

- 33 rows have no `ship_state`
- 10,138 rows have `amount = 0`
- Dates arrive as text, so the clean view converts them with `STR_TO_DATE(order_date, '%d-%m-%y')`

---

## Run it yourself

1. Put the CSV in `data/` as `Amazon_sales_data.csv`
2. Run `00_setup_and_cleaning.sql`. It creates the database and table, loads the data, runs quality checks and builds the `amazon_sales_clean` view
3. Run any file in `queries/` and compare with `results/`

You may need `SET GLOBAL local_infile = 1;` before the load step.

---

## Repo layout

```
amazon-sales-sql-analysis/
├── README.md
├── 00_setup_and_cleaning.sql
├── data/            # the CSV
├── queries/         # the 5 core questions + a bonus file (net revenue, cancel rate)
├── results/         # screenshots or CSV outputs of each query
└── insights.md      # optional longer write-up
```

---

## What I'd do next

- Cancellation rate by **state** and **size** (category is already done in the bonus query)
- Month-over-month revenue trend
- Return rates by category and size
- Rank states using window functions (`RANK() OVER`)
- A Power BI or Excel dashboard on top of these results

---

## About me

**Shubhankar Mondal**, Kolkata. Mechanical engineer by degree, accountant by profession, moving into data analytics.
[LinkedIn](https://www.linkedin.com/) · [GitHub](https://github.com/)
