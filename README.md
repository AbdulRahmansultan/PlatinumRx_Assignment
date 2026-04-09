# Data Analyst Assignment – PlatinumRx

## Project Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # Table creation + sample data (Hotel)
│   ├── 02_Hotel_Queries.sql         # Solutions: Hotel Part A (Q1–Q5)
│   ├── 03_Clinic_Schema_Setup.sql   # Table creation + sample data (Clinic)
│   └── 04_Clinic_Queries.sql        # Solutions: Clinic Part B (Q1–Q5)
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx         # 4-sheet workbook with data + formulas
├── Python/
│   ├── 01_Time_Converter.py         # Minutes → human-readable converter
│   └── 02_Remove_Duplicates.py      # Remove duplicate chars using loop
└── README.md
```

---

##  – SQL

### Hotel System 
| Q | Approach |
|---|----------|
| Q1 | `JOIN users ↔ bookings` + correlated subquery `MAX(booking_date)` per user |
| Q2 | `JOIN bookings ↔ booking_commercials ↔ items`, filter Nov 2021, `SUM(quantity × rate)` |
| Q3 | Same joins, filter Oct 2021 bill_date, `HAVING SUM > 1000` |
| Q4 | CTE → monthly item totals → `RANK()` both ASC and DESC per month |
| Q5 | CTE → customer monthly bills → `DENSE_RANK() DESC` → filter rank = 2 |

### Clinic System
| Q | Approach |
|---|----------|
| Q1 | `GROUP BY sales_channel`, `SUM(amount)` |
| Q2 | `GROUP BY uid`, `SUM(amount)`, `ORDER BY DESC LIMIT 10` |
| Q3 | Two CTEs (monthly revenue + monthly expenses) → `LEFT JOIN` → compute profit → CASE for status |
| Q4 | Profit per clinic per month → `RANK() OVER (PARTITION BY city ORDER BY profit DESC)` → rank = 1 |
| Q5 | Same → `DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC)` → rank = 2 |

**How to run:** Open MySQL Workbench (or any RDBMS), run `01_Hotel_Schema_Setup.sql` first, then `02_Hotel_Queries.sql`. Repeat for Clinic files.

---

## Spreadsheet

The workbook `Ticket_Analysis.xlsx` has 4 sheets:

| Sheet | Purpose |
|-------|---------|
| `ticket` | Raw ticket data (ticket_id, created_at, closed_at, outlet_id, cms_id) |
| `feedbacks` | Feedback data with **Q1 formula** in column D (ticket_created_at) |
| `Analysis` | Working table with helper columns + **Q2 summary** by outlet |
| `README` | Formula guide and color key |

### Q1 – ticket_created_at formula
```excel
=IFERROR(VLOOKUP(A2, ticket!$E:$B, 2, FALSE), "")
```
- Looks up `cms_id` (col A of feedbacks) in column E of the ticket sheet
- Returns the value from column B (created_at) — 2 columns to the left


---

## Phase 3 – Python

### 01_Time_Converter.py
```python
hours          = total_minutes // 60
remaining_mins = total_minutes % 60
```
**Examples:** `130 → "2 hrs 10 minutes"` | `110 → "1 hr 50 minutes"`

### 02_Remove_Duplicates.py
```python
result = ""
for char in input_string:
    if char not in result:
        result = result + char
```
Uses only a `for` loop and string comparison — no sets or built-in dedup functions.

---

## Assumptions
- SQL dialect: **MySQL** (uses YEAR(), MONTH(), HOUR() functions and LIMIT)
- For PostgreSQL replace `LIMIT` with `FETCH FIRST 10 ROWS ONLY` and date functions with `EXTRACT`
- Sample data is representative; real queries work the same on production-scale data
- Q4/Q5 (Hotel) and Q4/Q5 (Clinic) use session variables `@target_year` and `@target_month`; update these before running
