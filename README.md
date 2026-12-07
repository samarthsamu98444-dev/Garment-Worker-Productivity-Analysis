# Garment Worker Productivity Analysis

## Project Overview

This project analyzes garment manufacturing productivity using SQL and Python to understand employee performance, production efficiency, and the factors affecting productivity.

The objective is to identify productivity gaps, compare actual productivity against targeted productivity, and uncover patterns that can help manufacturing managers improve operational efficiency.

## Dataset

- **Dataset:** Productivity Prediction of Garment Employees
- **Source:** UCI Machine Learning Repository
- **Domain:** Garment Manufacturing
- **Main Table:** `garments_productivity`

### Key Features
- Department and Team
- Targeted Productivity
- Actual Productivity
- Standard Minute Value (SMV)
- Work in Progress (WIP)
- Overtime
- Incentive
- Idle Time
- Number of Workers
- Quarter and Date

## Tools & Technologies

- **SQL (SQLite):** Data exploration, aggregation, filtering, and productivity analysis.
- **Python:** Data handling and analysis.
- **Power BI:** Planned/ongoing data visualization and dashboard development.

## Analysis Performed

### SQL Analysis
- Explored dataset structure and record counts.
- Identified unique departments and teams.
- Checked missing values in WIP.
- Compared actual productivity with targeted productivity.
- Analyzed productivity gaps across teams.
- Examined productivity performance across quarters.
- Investigated the relationship between overtime and productivity.

### Python Analysis
- Loaded and explored the productivity dataset.
- Used Python for data handling and analysis.

## Key Findings

### 1. Team-wise Productivity Gaps

The percentage of records where actual productivity was below targeted productivity varied significantly across teams.

| Team | Below-target records (%) |
|---|---:|
| T8 | 44.95% |
| T7 | 41.67% |
| T6 | 32.98% |
| T9 | 32.69% |
| T10 | 30.00% |
| T11 | 28.41% |
| T5 | 26.88% |
| T2 | 24.77% |
| T4 | 18.10% |
| T12 | 16.16% |
| T1 | 14.29% |
| T3 | 11.58% |

**Observation:** Teams T8 and T7 have the highest percentages of below-target productivity records. These teams deserve further investigation to identify potential operational issues.

### 2. Business Questions

The analysis aims to answer:

- Which teams consistently struggle to achieve productivity targets?
- Does overtime contribute to improved productivity?
- How does productivity vary across quarters?
- Does idle time affect production efficiency?
- Are incentives associated with better productivity?
- Which departments demonstrate stronger productivity performance?

## Business Value

This analysis can help manufacturing managers:

- Identify underperforming teams.
- Monitor productivity against production targets.
- Investigate operational inefficiencies.
- Understand the impact of overtime and idle time.
- Make data-driven decisions to improve production efficiency.

## Project Structure

```text
Garment-Worker-Productivity-Analysis/
│
├── python.py
├── sqlite.sql
└── README.md
```

## Future Improvements

- Develop an interactive Power BI dashboard.
- Perform deeper analysis of overtime, incentives, and idle time.
- Identify productivity trends across quarters.
- Build predictive models to estimate employee productivity.

---

**Project Status:** SQL and Python analysis completed; dashboard development and further analysis are ongoing.
