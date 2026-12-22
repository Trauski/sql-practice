# SQL Practice

SQL exercises from my data engineering study plan, written for MySQL 8.0.
All queries use a small table of fictional crypto trades (prices in USD).

## Files

| File | Topics |
|---|---|
| `00-setup.sql` | creates the `estudos` database and the `operacoes` table |
| `01-select-where.sql` | SELECT, WHERE, AND / OR, date filters, calculated columns |
| `02-order-limit-distinct.sql` | ORDER BY, LIMIT, DISTINCT |
| `03-aggregation.sql` | COUNT, SUM, AVG, MIN, MAX, weighted average |

Next: GROUP BY, joins, subqueries, CTEs and window functions.

## How to run

1. Run `00-setup.sql` in MySQL Workbench. It drops and recreates the `operacoes` table.
2. Open any other file and run the queries one at a time.