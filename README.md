# Patient No-Show Predictive & Risk Analysis

**Database:** PostgreSQL  
**Tool:** pgAdmin 4  
**Domain:** Healthcare Analytics

## Project Overview

This project analyses 150,000 synthetic healthcare appointment records to explore patient no-show patterns, repeat visit behaviour and patient risk segments. The goal is to demonstrate how SQL analysis can help healthcare operations teams prioritise patient engagement and appointment follow-up.

> **Data disclosure:** The dataset is synthetically generated for portfolio demonstration. It does not contain real patient information. The high-risk cohort is deliberately defined in the synthetic data-generation logic; this project is a rule-based analytical demonstration, not a trained machine-learning prediction model.

## Project Objectives

- Analyse appointment outcomes and no-show rates.
- Validate record volumes and basic data quality.
- Examine no-show patterns by weekday, time slot and visit type.
- Analyse patient visit history using window functions.
- Compare a predefined high-risk cohort's contribution to total no-shows.
- Rank patients by observed no-show rate and create rule-based risk tiers.

## Dataset

The SQL scripts generate 150,000 appointment rows with patient, provider, appointment date, booking date, time slot, visit type, appointment status, lead days, age and gender fields.

Expected generated dimensions:
- 150,000 appointments
- 30,000 patients
- 35 providers

The exact outputs should be confirmed by running the validation queries in `SQL/03_Data_Validation.sql`.

## Key SQL Skills Demonstrated

- PostgreSQL
- CREATE TABLE and INSERT
- Data validation and conditional aggregation with `FILTER`
- GROUP BY and aggregate functions
- CTEs and subqueries
- CASE expressions
- Window functions: `ROW_NUMBER()`, `LAG()` and `COUNT() OVER()`
- Patient-level ranking and risk segmentation

## Repository Structure

```text
Patient-No-Show-Predictive-and-Risk-Analysis/
├── README.md
├── SQL/
│   ├── 01_Create_Table.sql
│   ├── 02_Generate_150K_Dataset.sql
│   ├── 03_Data_Validation.sql
│   ├── 04_No_Show_Analysis.sql
│   ├── 05_Patient_Risk_Analysis.sql
│   └── 06_CTE_Window_Functions.sql
└── Screenshots/
```

## How to Run

1. Create a PostgreSQL database named `Patient_NoShow_Analysis` in pgAdmin 4.
2. Open Query Tool for that database.
3. Run the scripts in numerical order from the `SQL` folder.
4. Run `02_Generate_150K_Dataset.sql` only once on an empty table. If rerunning from scratch, drop and recreate the table first.
5. Review the output of the validation and analysis queries.

## Interpreting the Risk Analysis

The predefined synthetic cohort uses patient IDs 1–6,000 as the high-risk group and the remaining patients as the comparison group. The cohort contribution query calculates the actual share of no-shows from the generated rows. The observed-rate ranking query is a separate analysis and may return a different contribution.

Do not interpret the predefined cohort result as predictive-model accuracy or causal evidence.

## Business Applications

The analysis can help healthcare operations teams:
- Identify patient segments that may need additional appointment reminders.
- Review time slots and visit types with higher observed no-show rates.
- Monitor repeat no-show behaviour.
- Prioritise outreach and rescheduling workflows.

These are potential operational actions; their impact would need to be measured using real-world data.

## Author

Pankaj Rana  
GitHub: https://github.com/ranapankaj5
