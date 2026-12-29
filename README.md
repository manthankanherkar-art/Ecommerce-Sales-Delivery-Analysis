# E-commerce Sales and Delivery Performance Analysis

End-to-end analysis of the Brazilian E-Commerce Public Dataset by Olist (available on Kaggle) using MySQL and Power BI.

![Dashboard](dashboard.png?v=2)
[Download Power BI Report (.pbix)](https://drive.google.com/file/d/1UcILRZiQxs03avuvMzLz3Z6_i1RBZ58R/view?usp=sharing)

## Objective

Understand sales trends, top categories and states, delivery performance, customer reviews and repeat purchases.

## Tools

- **MySQL:** database design, CSV import, validation and analysis queries
- **Power BI:** data modelling, DAX measures and an interactive dashboard

## Process

1. Imported 9 CSV files into MySQL and checked row counts.
2. Wrote SQL using joins, CTEs, views and window functions.
3. Built a Power BI data model with one-to-many relationships.
4. Created DAX measures and a one-page dashboard with Year, State and Category slicers.

## Key metrics (delivered orders)

| Metric | Value |
|---|---|
| Product sales (excluding freight) | R$ 13.22M |
| Orders | 96,478 |
| Average order value | R$ 137.04 |
| Unique customers | 93,358 |
| Repeat customers | 3.00% |
| Late deliveries | 6.77% |
| Average delivery time | 12.5 days |
| Average review score | 4.16 |

## Insights

- **Growth:** sales from January to August 2018 were about 141% higher than in the same months of 2017.
- **Peak month:** November 2017. The daily peak was 24 November (Black Friday) with 1,147 orders.
- **Categories:** health_beauty leads in sales, followed by watches_gifts and bed_bath_table.
- **States:** SP contributes about 38% of sales. SP, RJ and MG together contribute about 63%.
- **Delivery and reviews:** on-time orders average a 4.29 review score, late orders 2.27.
- **Retention:** only 3% of customers ordered more than once.

## Recommendations

- Investigate late deliveries in states with high late rates, such as AL and MA.
- Inform customers early when an order is likely to miss its estimated date.
- Test follow-up offers to encourage a second purchase.

## Limitations

- The dataset has no product cost, so profit is not calculated.
- 2016 data is sparse, so the monthly trend starts in January 2017.
- The link between late delivery and low ratings is an association, not proof of cause.
- The Category slicer does not filter the delivery, review and customer metrics.
