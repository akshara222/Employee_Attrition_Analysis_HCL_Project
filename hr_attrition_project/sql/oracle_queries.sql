-- Project 10: analysis queries (ANSI SQL; run on Oracle after oracle_ddl.sql + oracle_load.sql)

-- q1_attrition_by_department
SELECT j.department,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct,
       CASE WHEN COUNT(*) < 5 THEN 'low_sample' ELSE 'ok' END AS sample_flag
FROM fact_employee f
JOIN dim_job j ON j.job_key = f.job_key
GROUP BY j.department
ORDER BY attrition_rate_pct DESC;

-- q2_attrition_by_tenure_band
SELECT t.tenure_band,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct
FROM fact_employee f
JOIN dim_tenure_band t ON t.tenure_band_key = f.tenure_band_key
GROUP BY t.tenure_band, t.sort_order
ORDER BY t.sort_order;

-- q3_attrition_by_salary_band
SELECT s.salary_band,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct,
       ROUND(AVG(f.monthly_income), 0)                      AS avg_monthly_income
FROM fact_employee f
JOIN dim_salary_band s ON s.salary_band_key = f.salary_band_key
GROUP BY s.salary_band, s.sort_order
ORDER BY s.sort_order;

-- q4_attrition_by_gender
SELECT g.gender,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct
FROM fact_employee f
JOIN dim_gender g ON g.gender_key = f.gender_key
GROUP BY g.gender
ORDER BY attrition_rate_pct DESC;

-- q5_job_role_rank_vs_company
WITH role_stats AS (
    SELECT j.department, j.job_role,
           COUNT(*) AS headcount,
           SUM(f.attrition_flag) AS leavers
    FROM fact_employee f
    JOIN dim_job j ON j.job_key = f.job_key
    GROUP BY j.department, j.job_role
)
SELECT department, job_role, headcount, leavers,
       ROUND(100.0 * leavers / headcount, 2)                                         AS attrition_rate_pct,
       RANK() OVER (ORDER BY 1.0 * leavers / headcount DESC)                         AS attrition_rank,
       ROUND(100.0 * leavers / headcount
             - 100.0 * SUM(leavers) OVER () / SUM(headcount) OVER (), 2)             AS gap_vs_company_pp
FROM role_stats
ORDER BY attrition_rank;

-- q6_overtime_by_department
SELECT j.department, f.overtime,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct
FROM fact_employee f
JOIN dim_job j ON j.job_key = f.job_key
GROUP BY j.department, f.overtime
ORDER BY j.department, f.overtime;

-- q7_leavers_vs_stayers_profile
SELECT f.attrition,
       COUNT(*)                          AS headcount,
       ROUND(AVG(f.monthly_income), 0)   AS avg_monthly_income,
       ROUND(AVG(f.years_at_company), 2) AS avg_tenure_yrs,
       ROUND(AVG(f.age), 1)              AS avg_age
FROM fact_employee f
GROUP BY f.attrition;

-- q8_top_paid_leaver_per_department
SELECT department, employee_id, monthly_income, tenure_band
FROM (
    SELECT j.department, f.employee_id, f.monthly_income, t.tenure_band,
           ROW_NUMBER() OVER (PARTITION BY j.department ORDER BY f.monthly_income DESC) AS rn
    FROM fact_employee f
    JOIN dim_job j ON j.job_key = f.job_key
    JOIN dim_tenure_band t ON t.tenure_band_key = f.tenure_band_key
    WHERE f.attrition_flag = 1
) x
WHERE rn = 1
ORDER BY monthly_income DESC;

CREATE OR REPLACE VIEW vw_attrition_by_department AS
SELECT j.department,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct,
       CASE WHEN COUNT(*) < 5 THEN 'low_sample' ELSE 'ok' END AS sample_flag
FROM fact_employee f
JOIN dim_job j ON j.job_key = f.job_key
GROUP BY j.department
;

CREATE OR REPLACE VIEW vw_attrition_by_tenure AS
SELECT t.tenure_band,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct
FROM fact_employee f
JOIN dim_tenure_band t ON t.tenure_band_key = f.tenure_band_key
GROUP BY t.tenure_band, t.sort_order;

CREATE OR REPLACE VIEW vw_attrition_by_salary AS
SELECT s.salary_band,
       COUNT(*)                                             AS headcount,
       SUM(f.attrition_flag)                                AS leavers,
       ROUND(100.0 * SUM(f.attrition_flag) / COUNT(*), 2)   AS attrition_rate_pct,
       ROUND(AVG(f.monthly_income), 0)                      AS avg_monthly_income
FROM fact_employee f
JOIN dim_salary_band s ON s.salary_band_key = f.salary_band_key
GROUP BY s.salary_band, s.sort_order;

