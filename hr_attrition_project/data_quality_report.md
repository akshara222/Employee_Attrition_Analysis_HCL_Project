# Data-quality report: Employee Attrition (Project 10)

**Data source:** Public mirror: https://raw.githubusercontent.com/IBM/employee-attrition-aif360/master/data/emp_attrition.csv

## Before vs after cleaning
| Check | Before cleaning | After cleaning |
|---|---|---|
| Rows in raw file | 1470 | 1470 |
| Fully duplicated rows | 0 | 0 |
| Duplicate employee IDs | 0 | 0 |
| Null cells | 0 | 0 |
| Missing tenure | 0 | 0 |
| Salary outliers (IQR, flagged) | 114 | 114 |
| Departments below min group | 0 | 0 |

## Cleaning log
- **rows_in**: 1470
- **constant_columns_dropped**: ['EmployeeCount', 'Over18', 'StandardHours']
- **full_duplicates_removed**: 0
- **duplicate_ids_removed**: 0
- **unknown_attrition_dropped**: 0
- **age_invalid_set_null**: 0
- **income_non_positive_set_null**: 0
- **negative_tenure_set_null**: 0
- **tenure_gt_total_experience_flagged**: 0
- **missing_tenure_kept_as_Unknown**: 0
- **salary_outliers_flagged_not_removed**: 114
- **departments_flagged_low_sample**: []
- **rows_out**: 1470

## Rules applied
- Missing tenure -> `Unknown` tenure band (kept)
- Salary outliers (IQR 1.5x) -> flagged `SalaryOutlier = 1`, kept
- Departments with < 5 employees -> flagged `low_sample`
- Constant columns (EmployeeCount, Over18, StandardHours) dropped
- Edge-case unit tests (section 4b) passed
