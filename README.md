# E-Commerce Conversion Funnel & Drop-Off Analysis

## The Problem
Many shoppers browse products and add items to their cart without completing checkout. Using **DuckDB, SQL, and Python** on the October 2019 multi-category e-commerce clickstream dataset (`2019-Oct.csv`), this project measures session funnel conversion across steps, product categories, price tiers, and hours of the day, and translates those findings into an interactive **Power BI dashboard**, a **Figma cart UX redesign**, and an **A/B testing plan**.

---

## Funnel Summary & Key Findings
* **Overall Session Funnel:** `826,147` viewed sessions → `228,145` carted sessions (**27.6%** view-to-cart) → `29,326` purchased sessions (**12.9%** cart-to-purchase; **3.5%** overall view-to-purchase).
* **Biggest Drop-Off:** **87.1%** of sessions that add an item to the cart do not complete a purchase, making cart review and checkout the highest-priority stage to optimize.
* **Price Tier Concentration:** The majority of completed orders occur in lower price bands (**Under $5** and **$5 – $15**), indicating higher purchase hesitation as cart value increases.
* **Time-of-Day Pattern:** Cart-to-purchase conversion starts low in late-night/early-morning hours (hours 0–3 around **4.8%–5.7%**) and rises steadily through the morning (peaking around hour 9 at **12.6%**).

---

## Power BI Dashboard
![Power BI Funnel Overview](images/funnel_overview.png)

---

## Proposed Cart & Checkout UX Redesign (Figma)
To address the **87.1%** post-cart drop-off, the redesigned mobile cart eliminates forced account creation and hidden shipping/tax surprises:
* **Upfront Cost Transparency:** Free-shipping progress banner plus itemized shipping and estimated tax before checkout.
* **Low-Friction Checkout:** Prominent **Guest Checkout** and **Apple Pay** express options above the fold alongside clear delivery estimates and return guarantees.

![Figma Cart UX Redesign](images/figma_cart_redesign.png)

---

## Proposed A/B Test Plan
* **Hypothesis:** Replacing mandatory account sign-in and deferred shipping calculation with upfront total pricing and guest/express checkout will reduce cart abandonment.
* **Primary Metric:** Cart-to-purchase conversion rate (baseline: **12.9%**).
* **Secondary / Guardrail Metrics:** Checkout initiation rate, express payment adoption, and post-purchase account creation rate.

---

## Data Quality & Caveats
* **Source:** Kaggle *eCommerce Behavior Data from Multi-Category Store* (`2019-Oct.csv`).
* **Caveats:** Missing `category_code` values are labeled `'unknown'`, zero/negative prices are excluded from price-band analysis, and occasional sessions contain a purchase event without a preceding view in the same session log.

---

## Repository Structure
* `notebooks/` — Exploratory and SQL funnel analysis notebook (`01_explore_data.ipynb`)
* `sql/` — SQL funnel queries (`funnel_queries.sql`)
* `dashboard/` — Exported funnel CSVs and Power BI report (`.pbix`)
* `figma/` — UI/UX design source files
* `images/` — Dashboard and UX redesign screenshots (`funnel_overview.png`, `figma_cart_redesign.png`)
