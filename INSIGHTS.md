# Insights — SQLite Analytics Challenge

## Task 1: Top 5 Customers by Total Spend

- Jacob Foster is the top-spending customer at **$8,722.67**, nearly $500 more than the second-place customer Ethan Gomez ($8,206.19), indicating a small group of very high-value buyers.
- The gap between 2nd place (Ethan Gomez, $8,206.19) and 3rd place (Sophia Ahmed, $5,471.57) is over $2,700 — suggesting the top two customers are significantly more active or purchase higher-priced items than the rest.
- The bottom two of the top five (Lucas Hale at $4,438.25 and Emma Young at $4,409.83) are nearly identical in spend, separated by less than $30.

## Task 2: Revenue by Product Category

- **Electronics is the dominant category** by a wide margin, generating **$25,364.23** in total revenue — nearly double the next category (Furniture at $12,712.00).
- Electronics and Furniture together account for the overwhelming majority of revenue, while Grocery ($405.72) and Stationery ($319.24) contribute very little — under 2% combined.
- When filtering to **Delivered orders only**, the category ranking stays the same (Electronics → Furniture → Grocery → Stationery), but total revenue drops significantly — Electronics falls to $13,616.93, meaning roughly 46% of Electronics revenue comes from non-Delivered orders (pending, cancelled, etc.).
- The Delivered-only filter reveals that Furniture retains about 69% of its all-orders revenue ($8,750 vs $12,712), while Electronics retains only ~54%, suggesting Electronics may have a higher rate of cancellations or returns.

## Task 3: Employees Above Their Department Average

- **5 employees across 5 departments** earn above their department's average salary.
- Alice Nguyen in Sales has the largest gap above her department average — earning $72,000 against a department average of $61,000, an $11,000 difference.
- Maya Bennett in IT earns $112,000 against a department average of $105,333 — the highest individual salary of any employee in this result set.
- The above-average employees in Operations (Kira Patel) and Finance (Farah Garcia) sit only slightly above their department averages ($500 and $1,500 respectively), suggesting those departments have fairly even pay distribution.

## Task 4: Cities with the Most Gold Loyalty Customers

- **Tampa is the only city with Gold loyalty customers**, with 4 Gold members — and all 4 customers in Tampa are Gold, making it a 100% Gold city.
- Every other city in the database (Brandon, Clearwater, Lakeland, Orlando, Sarasota, St. Petersburg) has zero Gold customers and only one customer each, all at either Silver or Bronze level.
- This heavy concentration of loyal customers in Tampa could reflect a local marketing campaign, store presence, or demographic skew — and suggests opportunity to grow Gold membership in surrounding cities like St. Petersburg and Clearwater.
- The customer base outside Tampa is very small and geographically spread, which may indicate the business is still expanding into the broader Florida market.