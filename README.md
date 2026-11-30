# E-Commerce Conversion Funnel & Drop-Off Analysis

## The Problem
Many shoppers browse cosmetic products and add items to their cart without completing checkout. Using DuckDB, SQL, and Python on the October 2019 cosmetics clickstream dataset (`2019-Oct.csv`), this project measures session funnel conversion across steps, product categories, price tiers, and hours of the day, and outlines UI/UX and A/B testing improvements.

## Funnel Summary & Key Findings
- **Overall Session Funnel:** **826,147** viewed sessions -> **228,145** carted sessions (**27.6%** view-to-cart) -> **29,326** purchased sessions (**12.9%** cart-to-purchase; **3.5%** view-to-purchase).
- **Biggest Drop-Off:** **87.1%** of sessions that add an item to the cart do not complete a purchase, making cart review and checkout the highest-priority stage to improve.
- **Time-of-Day Pattern:** Cart-to-purchase conversion starts low in late-night/early-morning hours (hours `0`-`3` around **4.8%-5.7%**) and rises through the morning (hour `9` at **12.6%**).

## Data Quality & Caveats
- **Source:** Kaggle *eCommerce Events History in Cosmetics Shop* (`2019-Oct.csv`).
- **Caveats:** Missing `category_code` values are labeled `'unknown'`, zero/negative prices are excluded from price-band analysis, and occasional sessions contain a `purchase` event without a preceding `view` in the same session log.

## Next Steps (Dashboard, UX Mockup & A/B Test)
1. **2-Page Power BI Report:** Visualize overall funnel and segment/hour breakdowns using the CSVs in `dashboard/`, and save screenshots in `images/`.
2. **Figma UI/UX Fix:** Design a streamlined cart/checkout screen in `figma/` to reduce post-cart abandonment.
3. **A/B Test Plan:** Test the proposed UI change using cart-to-purchase conversion rate as the primary metric.

## Repository Structure
- `notebooks/` - Exploratory and SQL funnel notebook (`01_explore_data.ipynb`)
- `sql/` - SQL funnel queries (`funnel_queries.sql`)
- `dashboard/` - Exported funnel CSVs and Power BI report
- `figma/` - UI/UX mockup exports
- `images/` - Dashboard screenshots
