# Superstore Sales Analysis: where the store loses money

I looked at a retail dataset (9,994 order lines, January 2014 to December 2017) to find out which products, regions and discount levels make money for the store and which ones lose it. I loaded and checked the data in Python, queried it in SQL Server, and built a Power BI dashboard.

![Dashboard](images/dashboard%20of%20superstore.png)

## Key findings

The store sold $2.30M and made $286.4K profit, a margin of about 12.5%.

1. **Furniture sells a lot and keeps little.** It brings in $742K in sales but only a 2.5% margin. Technology and Office Supplies keep about 17%.
2. **Three sub-categories lose money:** Tables (-$17.7K), Bookcases (-$3.5K) and Supplies (-$1.2K). Tables and Bookcases are discounted heavily, 26% and 21% on average.
3. **Discounts above 20% turn orders into losses.** Margin is 29.5% with no discount, 11.9% up to 20%, -15.3% between 21% and 40%, and -77.4% above 40%. The 14% of order lines in the two losing bands lost about $135K.
4. **Exactly 10 states lose money.** The biggest losses are Texas (-$25.7K), Ohio (-$17.0K), Pennsylvania (-$15.6K) and Illinois (-$12.6K). Their average discount is 28% to 39%, against 15.6% for the whole store.
5. **A few expensive products cause a large part of the losses.** The worst is a Cubify CubeX 3D printer (-$8.9K on 9 units, 53% average discount). Eight of the ten worst products had average discounts between 28% and 53%.
6. **Sales peak every year between September and December.** The Central region has the lowest margin (7.9%).

## How I did it

1. **Python (pandas):** loaded the CSV, checked its shape, column types, missing values and duplicates (none found), and saved a UTF-8 copy for SQL Server.
2. **SQL Server:** imported all columns as text, then built a typed `orders` table with `TRY_CAST` and `TRY_CONVERT` (dates are month/day/year). Wrote `GROUP BY` queries for category, sub-category, state, discount band, month and worst products, and saved them as views.
3. **Power BI:** connected to the six views in Import mode and built four charts and two summary cards.

## Limits

- The dataset has no cost column, so I can see where profit is negative but not why.
- Heavy discounts and losses go together, but the data does not prove that discounts are the only cause. Supplies loses money with a low average discount (7.7%), and Balt round tables lose money at 20%.
- Averages hide detail, so the discount-band view is a stronger check than the average per sub-category.

## Files

| Folder | What is in it |
|---|---|
| `data/` | Original Superstore CSV and the UTF-8 copy used in SQL Server |
| `notebook/` | Python notebook: loading and checking the data |
| `sql/` | The analysis queries |
| `powerbi/` | Power BI dashboard file |
| `images/` | Dashboard screenshot |

Data source: Superstore sales dataset from Kaggle.
