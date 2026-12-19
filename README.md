# CartGrid E-commerce — PostgreSQL Sales Report & Data Quality Audit

An end-of-month executive sales reporting and structural data quality analysis project built in **PostgreSQL (pgAdmin 4)**. The project consolidates customer, order, and product tables to identify high-value Tech customers while auditing the database for disconnected ("orphan") order records.

## Key Queries

### 1. Executive Sales Report (Multi-Table `INNER JOIN` + Aggregation)

```sql
SELECT
    C.first_name,
    C.last_name,
    SUM(P.price) AS total_sales
FROM customers C
INNER JOIN orders O
    ON C.id = O.customer_id
INNER JOIN products P
    ON O.product_id = P.id
WHERE O.status = 'Completed'
  AND P.category LIKE 'Tech%'
GROUP BY
    C.first_name,
    C.last_name
HAVING SUM(P.price) > 50
ORDER BY
    total_sales DESC;
```

### 2. Data Quality Audit (`LEFT JOIN` Orphan Record Detection)

```sql
SELECT
    O.id AS order_id,
    O.order_date,
    O.customer_id
FROM orders O
LEFT JOIN customers C
    ON O.customer_id = C.id
WHERE C.id IS NULL;
```

## Key Findings

| Metric | Result |
|---|---|
| **High-Value Tech Customers (`> $50`)** | **18** matched customers (Top customer: Emma Smith at **$1,820.00**) |
| **Matched Completed Tech Revenue** | **$11,670.00** (across 36 valid completed Tech orders) |
| **Orphan Order Records Detected** | **3** orders (`#48`, `#49`, `#50`) referencing non-existent customer IDs (`999`, `888`, `777`) |
| **Unattributed Tech Revenue** | **$950.00** silently excluded by `INNER JOIN`, uncovered via `LEFT JOIN` + `IS NULL` |

## Repository Contents

| File | Description |
|---|---|
| [`sales_report_queries.sql`](./sales_report_queries.sql) | Cleanly formatted PostgreSQL script containing setup confirmation, the consolidated sales report query, and the orphan-record audit query. |
| [`report_export.csv`](./report_export.csv) | Exported results of the main sales query listing all 18 qualifying customers and their total Tech sales. |
| [`vp_email_reply.txt`](./vp_email_reply.txt) | Executive summary email to the VP of Operations detailing the 3 orphan records, `INNER JOIN` vs. `LEFT JOIN` mechanics, and revenue impact. |

---

*Built as part of the **Sprints x Train to Hire — Full-Stack Software Development** track.*
