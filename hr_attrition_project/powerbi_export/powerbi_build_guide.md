# Power BI build guide (about 20 minutes)

## 1. Load
Home > Get data > Text/CSV: load the 6 CSVs in powerbi_export/ (dim_job, dim_gender, dim_age_band, dim_tenure_band, dim_salary_band, fact_employee).

## 2. Model (Model view)
One-to-many, single direction, dimension -> fact:
- dim_job[JobKey]              -> fact_employee[JobKey]
- dim_gender[GenderKey]        -> fact_employee[GenderKey]
- dim_age_band[AgeBandKey]     -> fact_employee[AgeBandKey]
- dim_tenure_band[TenureBandKey] -> fact_employee[TenureBandKey]
- dim_salary_band[SalaryBandKey] -> fact_employee[SalaryBandKey]
Sort TenureBand by SortOrder, SalaryBand by SortOrder, AgeBand by SortOrder (Column tools > Sort by column).
Create a hierarchy in dim_job: Department > JobRole.

## 3. Measures
New table "_Measures" and paste dax_measures.txt.

## 4. Report page 1: Overview
- KPI cards (5+): Headcount, Leavers, Attrition Rate %, Avg Income Leavers, Overtime Attrition %
- Bar: Attrition Rate % by dim_job[Department]   (drill-down to JobRole using the hierarchy)
- Column: Attrition Rate % by dim_tenure_band[TenureBand]
- Column: Attrition Rate % by dim_salary_band[SalaryBand]
- SLICERS: dim_job[Department], dim_gender[Gender], plus (optional) fact_employee[OverTime]
## 5. Report page 2: Drivers
- Clustered column: Attrition Rate % by OverTime, legend = Department
- Matrix heatmap: rows = Department, columns = TenureBand, values = Attrition Rate % (conditional formatting: background colour scale)
- Scatter / bar: Avg Monthly Income by Attrition
- Text box: paste the insights from the notebook (section 9)
## 6. Verify
Total Headcount and Attrition Rate % on the Overview page must equal the notebook reconciliation table (section 8).
Save as project10_attrition.pbix. Record a 2-3 minute demo video walking through the KPIs, slicers and drill-down.
