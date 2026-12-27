# Delivery Performance and Customer Satisfaction in E-Commerce

How do delivery delays relate to seller performance and customer reviews in an online marketplace? We studied this with the Olist Brazilian e-commerce dataset (about 100,000 orders, 2016-2018).

Group project (team of four) for OPIM 5272, Data Management and Business Process Modeling, University of Connecticut, Spring 2026.

## What we did

- Mapped the order fulfilment and review process
- Drew a Crow's Foot ER diagram of the nine tables and assessed normalization (3NF)
- Wrote five SQL queries on delays, review scores and seller performance
- Turned the results into recommendations for the marketplace

## Key findings

| Delivery status | Orders | Average review | 1-2 star reviews |
|---|---|---|---|
| On time | 88,652 | 4.30 | 9% |
| Delayed | 7,826 | 2.57 | 52% |

About 8% of delivered orders arrived late. We recommend a seller delivery scorecard, a reliable-seller badge, early delay alerts, regional carrier partnerships and minimum performance standards.

These results show an association between delays and lower ratings, not proof of cause.

## Files

| Path | Contents |
|---|---|
| `sql/` | The five queries (SQLite syntax) |
| `docs/er_diagram.png` | ER diagram |
| `presentation/` | Final slides, lightly corrected after the course |

![ER diagram](docs/er_diagram.png)

## Data

Download the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) from Kaggle. The data is not included here. The queries expect tables named `orders`, `order_items`, `reviews` and `sellers`.
