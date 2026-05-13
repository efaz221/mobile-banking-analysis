# Mobile Banking Analytics SQL Project

## Project Overview

This project analyzes mobile banking transaction data using PostgreSQL.

The analysis focuses on:
- customer transaction behavior
- transaction success and failure patterns
- district-wise transaction activity
- merchant performance
- payment method analysis
- fraud detection style analysis

The project is inspired by real-world mobile financial services platforms such as bKash and Nagad.

---

## Database Schema

The database contains the following tables:

1. customers
2. agents
3. merchants
4. transaction_types
5. transactions

---

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- JOIN
- CASE WHEN
- CTE (Common Table Expressions)
- Window Functions
- Views
- Aggregate Functions
- HAVING

---

## Key Analysis Performed

### Customer Analysis
- Top customers by transaction amount
- Customer transaction frequency

### Transaction Analysis
- Total transaction volume
- Peak transaction hours
- Payment method analysis
- Transaction status analysis

### Merchant Analysis
- Merchant revenue analysis
- Transaction trends

### Fraud Detection Style Analysis
- High-value transaction detection
- Failed transaction monitoring

---

## Example Business Insights

- Most transactions occur during evening hours.
- QR and USSD transactions show operational importance.
- A small group of customers contributes significantly to total transaction volume.
- High-value transactions may require additional fraud monitoring.

---

## Tools Used

- PostgreSQL
- pgAdmin
- VS Code
- GitHub

---

## Project Structure

mobile-banking-analysis/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_reference_data.sql
│   ├── 03_generate_analysis.sql
│   ├── 04_advanced_queries.sql
│   └── 05_views.sql
│
└── README.md

---

## Author

Shafayet Efaz