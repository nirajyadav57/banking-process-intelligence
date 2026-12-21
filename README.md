# Banking process intelligence

**Where did the extra minutes go?** In this simulated service desk, late closures rose from 124 in January to 234 in February 2026. Both months had 600 requests. Online requests accounted for **107 of the 110 additional late closures**.

[Executive report](reports/Executive_Report.pdf) · [Python notebook](Banking_Process_Intelligence.ipynb) · [SQL event intervals](sql/07_14_event_intervals.sql) · [Monthly results](data/monthly_channel.csv)

![Service dashboard comparing January and February](reports/dashboard.png)

## What changed online?

| Measure | January | February |
|---|---:|---:|
| Late requests | 52 of 299 | 159 of 310 |
| Over 30 minutes | 17.39% | 51.29% |
| Multiple reviews | 13.38% | 49.03% |
| Average first wait | 9.40 min | 9.53 min |
| Average time to close | 24.35 min | 35.30 min |

Online requests took an extra 10.94 minutes on average. The [stage breakdown](data/change_by_stage.csv) attributes 7.34 minutes of that increase to time between reviews. Single-review requests contribute zero minutes to this measure. Among requests that returned for review, the gap stayed near 20.6 minutes. **More requests returned for review.**

## Decision

Investigate why online requests returned before adding staff to the first queue. Sample both standard and complex cases and record the reason for each return. If missing information is common, randomly test a clearer checklist within each complexity group. Keep all required reviews and track late closures, abandonment and verification errors.

The log has no reason codes. It cannot establish whether a second review was avoidable. The [January model](reports/model_comparison.csv) missed 181 of 234 February delays at a 50% cutoff. Final review counts would reveal information unavailable at submission, so the model excludes them.

## Reproduce the analysis

1. Download and extract this repository. Open the notebook in Google Colab, run all cells and select [Service_Events.csv](data/Service_Events.csv) when prompted. For local Jupyter, install the packages in requirements.txt and run the notebook from the repository root.
2. Follow the cleaning and SQL checks. Removing eight exact duplicate exports leaves 5,398 events for 1,200 requests. A review at a new timestamp is a separate event. Each request takes one row in the analysis table.
3. Open reports/Explore.html locally and select Online with all complexity levels to reproduce the table. The [Power BI folder](powerbi/) includes data, DAX measures and build instructions.
4. Run `python verify_sql.py` from the extracted folder to check the included database. Expected totals are 1,200 requests, 358 late closures and 299 repeat reviews. A fresh notebook run writes its own outputs to Banking_Portfolio/.

**Niraj Kumar Khidhari Yadav** · Portfolio study using synthetic data and AI-assisted development and testing. No bank affiliation, live customer data, deployed model or measured savings.
