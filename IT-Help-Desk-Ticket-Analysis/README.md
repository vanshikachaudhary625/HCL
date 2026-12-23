# IT Help-Desk Ticket Analysis

A portfolio-ready data analytics project that studies IT support tickets, resolution time, SLA performance, ticket categories, priorities and agent workload.

## Project overview
Support teams need to understand incoming demand, resolve issues efficiently and meet service-level agreements (SLAs). This project turns ticket-level data into operational KPIs and an interactive dashboard.

## Tech stack
- **Python:** Pandas for cleaning, feature engineering and analysis
- **Oracle SQL:** table design, aggregations, analytic functions and reporting view
- **Dashboard:** HTML, CSS and Chart.js
- **Data:** 150 synthetic help-desk ticket records included in `data/`

## Repository structure
```text
IT-Help-Desk-Ticket-Analysis/
├── data/helpdesk_tickets.csv
├── python/analyze_tickets.py
├── sql/helpdesk_analysis.sql
├── dashboard/index.html
├── reports/                 # generated after running Python
├── docs/                    # project documentation
├── requirements.txt
└── README.md
```

## KPIs
1. Total tickets
2. Resolved tickets
3. Open tickets
4. Average resolution time (hours)
5. SLA breach percentage
6. Average customer rating

## Run the Python analysis
```bash
python -m pip install -r requirements.txt
python python/analyze_tickets.py
```

The script writes cleaned data, category/priority/month summaries, SLA breakdown and a KPI JSON summary into `reports/`.

## View the dashboard
Open `dashboard/index.html` in a modern browser. An internet connection is required to load Chart.js from its CDN.

## Oracle SQL
Run `sql/helpdesk_analysis.sql` in Oracle SQL Developer. Import `data/helpdesk_tickets.csv` into `HELPDESK_TICKETS` using the Import Data wizard, mapping timestamps to `TIMESTAMP` and blank numeric values to `NULL`.

## Data dictionary
| Column | Meaning |
|---|---|
| ticket_id | Unique ticket identifier |
| created_at | Ticket creation timestamp |
| resolved_at | Resolution timestamp; blank for unresolved tickets |
| category | Issue category |
| priority | Low, Medium, High or Critical |
| status | Resolved, Open, In Progress or Reopened |
| agent | Assigned support agent |
| customer_rating | Customer rating from 1 to 5 |
| sla_hours | Target resolution time in hours |
| resolution_hours | Recorded resolution duration |

## Data quality and limitations
- The included data is **synthetic demo data**, not real customer or company data.
- The Python script checks duplicate IDs, missing IDs, invalid creation dates and unresolved tickets.
- Resolution duration is recalculated from timestamps when both are present.
- This sample demonstrates an analysis workflow; findings should not be generalized to a real support organization.

## Author
Vanshika Chaudhary
