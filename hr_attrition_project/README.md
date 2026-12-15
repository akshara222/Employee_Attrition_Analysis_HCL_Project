# Project 10: Employee Attrition Analysis

**Domain:** HR and education | **Stack:** Python, SQL (Oracle-compatible), Power BI
**Data:** Public mirror: https://raw.githubusercontent.com/IBM/employee-attrition-aif360/master/data/emp_attrition.csv

## Problem statement
Find where, how much and why employees leave, so HR can target retention. KPI definitions are in the notebook (section 1).

## Headline results
- Headcount: **1,470** | Leavers: **237** | Attrition rate: **16.12%**

## Insights
1. Department: **Sales** has the highest attrition (20.6%, 92 of 446), versus 13.8% in Research & Development; company average is 16.1%.  [Chart 01]
2. Tenure: attrition peaks in the **0-1 yrs** band (34.9%). Employees with <=1 year of tenure leave at 34.9% vs 16.1% overall, so the first year is the biggest retention risk.  [Charts 01, 04]
3. Salary: the **Low (<3k)** band loses 28.6% of employees against 8.9% in the **High (10k+)** band; median income of leavers is 3,202 vs 5,204 for stayers.  [Charts 01, 03]
4. Overtime: employees working overtime leave at **30.5%** vs 10.4% for those who do not (**2.9x** the rate).  [Chart 02]
5. Job role: **Sales Representative** is the highest-attrition role (39.8%, n=83).  [Chart 03]

## Top attrition drivers
1. **JobRole**: Sales Representative leaves at 39.8% vs 2.5% for Research Director (spread 37.3 pp)
2. **TenureBand**: 0-1 yrs leaves at 34.9% vs 6.7% for 11-20 yrs (spread 28.2 pp)
3. **AgeBand**: <=25 leaves at 35.8% vs 9.2% for 36-45 (spread 26.6 pp)

## Folder contents
| Path | What it is |
|---|---|
| `Project10_Employee_Attrition_Analysis.ipynb` | The full pipeline (this notebook) |
| `charts/` | Star-schema diagram and insight charts (PNG) |
| `sql/oracle_ddl.sql`, `sql/oracle_load.sql`, `sql/oracle_queries.sql` | Oracle DDL, load script, analysis queries and views |
| `sql/hr_attrition.db` | SQLite mirror used to run and verify the queries |
| `powerbi_export/` | Star-schema CSVs, `dax_measures.txt`, `powerbi_build_guide.md` |
| `data_quality_report.md` | Before/after data quality and cleaning log |

## How to run
1. Open the notebook in Google Colab. Upload `WA_Fn-UseC_-HR-Employee-Attrition.csv` (Kaggle: *IBM HR Analytics Employee Attrition & Performance*) to the file panel.
2. Runtime > Run all. Download `project10_deliverables.zip` from the last cell.
3. For Oracle: run `oracle_ddl.sql`, then `oracle_load.sql`, then `oracle_queries.sql`.
4. For Power BI: follow `powerbi_export/powerbi_build_guide.md`.

## Verification
Attrition rate by department and by tenure band was checked four ways (manual Python count on raw rows, pandas, SQL, Power BI export CSV) and agrees exactly. All acceptance criteria pass (notebook section 13).
