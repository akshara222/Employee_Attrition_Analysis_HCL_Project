-- Project 10: Employee Attrition Analysis | Oracle DDL (star schema)
CREATE TABLE dim_job (
    job_key      NUMBER(5)      PRIMARY KEY,
    department   VARCHAR2(60)   NOT NULL,
    job_role     VARCHAR2(80)   NOT NULL
);
CREATE TABLE dim_gender (
    gender_key   NUMBER(3)      PRIMARY KEY,
    gender       VARCHAR2(20)   NOT NULL
);
CREATE TABLE dim_age_band (
    age_band_key NUMBER(3)      PRIMARY KEY,
    age_band     VARCHAR2(20)   NOT NULL,
    sort_order   NUMBER(3)
);
CREATE TABLE dim_tenure_band (
    tenure_band_key NUMBER(3)   PRIMARY KEY,
    tenure_band     VARCHAR2(20) NOT NULL,
    sort_order      NUMBER(3)
);
CREATE TABLE dim_salary_band (
    salary_band_key NUMBER(3)   PRIMARY KEY,
    salary_band     VARCHAR2(30) NOT NULL,
    sort_order      NUMBER(3)
);
CREATE TABLE fact_employee (
    employee_id      NUMBER(8)    PRIMARY KEY,
    job_key          NUMBER(5)    NOT NULL REFERENCES dim_job(job_key),
    gender_key       NUMBER(3)    NOT NULL REFERENCES dim_gender(gender_key),
    age_band_key     NUMBER(3)    NOT NULL REFERENCES dim_age_band(age_band_key),
    tenure_band_key  NUMBER(3)    NOT NULL REFERENCES dim_tenure_band(tenure_band_key),
    salary_band_key  NUMBER(3)    NOT NULL REFERENCES dim_salary_band(salary_band_key),
    attrition_flag   NUMBER(1)    NOT NULL CHECK (attrition_flag IN (0,1)),
    attrition        VARCHAR2(3)  NOT NULL,
    age              NUMBER(3),
    monthly_income   NUMBER(10,2),
    years_at_company NUMBER(3),
    total_working_years NUMBER(3),
    years_since_last_promotion NUMBER(3),
    distance_from_home NUMBER(4),
    overtime         VARCHAR2(3),
    business_travel  VARCHAR2(30),
    marital_status   VARCHAR2(20),
    job_satisfaction NUMBER(1),
    work_life_balance NUMBER(1),
    environment_satisfaction NUMBER(1),
    stock_option_level NUMBER(1),
    salary_outlier   NUMBER(1)
);
