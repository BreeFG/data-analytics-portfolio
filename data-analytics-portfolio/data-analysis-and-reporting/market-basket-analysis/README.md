# Market Basket Analysis with Apriori

Association rule mining on a small transaction database, the same technique retailers use to find products that are bought together.

## What it covers
- Encoded transactions into a one-hot table with `TransactionEncoder`.
- Computed **support** for single items and item sets.
- Computed **confidence** for specific rules (for example, {b, c} → {a} and {a} → {b, c}).
- Found frequent item sets with the **Apriori** algorithm (minimum support 0.5) and generated all association rules.

## Files
- [market_basket_apriori.ipynb](market_basket_apriori.ipynb)

## Tools
Python · pandas · mlxtend

*Data mining coursework, M.S. Data Science and Analytics, Old Dominion University.*
