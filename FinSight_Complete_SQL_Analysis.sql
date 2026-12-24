USE finsight;

-- Loan Portfolio Overview
select 
count(*) as total_accepted_loans,
round(sum(loan_amnt),2) as total_loan_amt,
round(sum(funded_amnt),2) as total_funded_amt,
round(sum(loan_amnt)/count(*),2) as avg_loan_amt,
round(sum(funded_amnt)/count(*),2) as avg_funded_amt,
round(avg(int_rate),2) as avg_int_rate,
round(sum(installment),2) as total_installment_amt 
from accepted_loans;

-- Loan Portfolio Overview part 2
-- Year-wise Loan Issuance Trend
select 
year(issue_d) as loan_year,
count(*) as loan_issuance,
round(sum(loan_amnt),2) as total_loan_amt,
round(sum(funded_amnt),2) as total_funded_amt,
round(avg(int_rate),2) as avg_int_rate
from accepted_loans
GROUP BY year(issue_d)
ORDER BY loan_year;

-- Month-wise Loan Issuance Trend
select 
date_format(issue_d,'%Y-%m') as loan_mn,
count(*) as loan_issuance,
round(sum(loan_amnt),2) as total_loan_amt,
round(sum(funded_amnt),2) as total_funded_amt,
round(avg(int_rate),2) as avg_int_rate
from accepted_loans
GROUP BY date_format(issue_d,'%Y-%m')
ORDER BY loan_mn;

-- Term-wise Loan Distribution
select 
term,
count(*) as loan_count,
round(count(*)/(select count(*) from accepted_loans)*100,2) as loan_share
from accepted_loans
group by term;

-- Term-wise Loan Performance
select 
term,
round(sum(loan_amnt)/count(*),2) as avg_loan_amt,
round(avg(int_rate),2) as avg_int_rate
from accepted_loans 
group by term;


-- Borrower Profile Analysis
-- Loan Distribution by Income Group
with income_group as (
select
annual_inc,loan_amnt,
case
when annual_inc >= 100000 then 'High Income'
when annual_inc between 75000 and 100000 then 'Upper Middle Income'
when annual_inc between 50000 and 75000 then 'Middle Income'
when annual_inc between 30000 and 50000 then 'Lower Middle Income'
else 'Low Income'
end as IncomeGroup 
from accepted_loans
)
select 
IncomeGroup,
count(*) as loan_count,
round(sum(loan_amnt),2) as total_loan_amt,
round(avg(annual_inc),2) as avg_annual_income
from income_group
group by IncomeGroup;

-- DTI Analysis
with dti_group as (
select 
dti,loan_amnt,
case
when dti >= 40 then 'Extremely High DTI'
when dti between 30 and 40 then 'Very High DTI'
when dti between 20 and 30 then 'High DTI'
when dti between 10 and 20 then 'Moderate DTI'
else 'Low DTI'
end as DTI_Range
from accepted_loans
)
select 
DTI_Range,
round(avg(dti),2) as avg_dti,
count(*) as loan_cnt,
round(sum(loan_amnt)/count(*),2) as avg_loan_amt
from dti_group 
group by DTI_Range;

-- Home Ownership Analysis
select
home_ownership,
count(*) as catg_loan_cnt,
round(count(*)/(select count(*) from accepted_loans)*100,2) as loan_share,
round(sum(loan_amnt)/count(*),2) as avg_loan_amt
from accepted_loans
group by home_ownership;

-- Employment & Income Verification Analysis
-- Employment Length Analysis
select
emp_length,
count(*) as loan_cnt,
round(avg(annual_inc),2) as avg_annual_inc
from accepted_loans 
GROUP BY emp_length;

-- Income Verification Analysis
select
verification_status,
count(*) as loan_cnt 
from accepted_loans 
group by verification_status;

-- Credit Risk Analysis
-- Credit Grade-wise Loan Analysis
select 
grade,
count(*) as loan_cnt,
round(sum(loan_amnt)/count(*),2) as avg_loan_amt,
round(avg(int_rate),2) as avg_int_rate
from accepted_loans 
GROUP BY grade
order by grade;

-- FICO Score & Loan Performance
select 
loan_status,
count(*) as loan_cnt,
round(avg(fico_range_low),2) as avg_fico_low,
round(avg(fico_range_high),2) as avg_fico_high,
round((avg(fico_range_low)+avg(fico_range_high))/2,2) as avg_fico_score
from accepted_loans
group by loan_status;

-- Grade-wise Charge-Off Analysis
select 
grade,
count(*) as total_loan_cnt,
sum(case when loan_status = 'Charged Off' then 1 else 0 end) as charged_off_loan_cnt,
round (
		sum(case when loan_status = 'Charged Off' then 1 else 0 end)/
        count(*)*100,2)
as 'Charge-Off Rate'
from accepted_loans
group by grade
order by grade;

-- Default & Delinquency Analysis
-- Loan Status Distribution
select 
loan_status,
count(*) as total_loan_cnt,
round(count(*)/(select count(*) from accepted_loans)*100,2) as status_pct
from accepted_loans 
group by loan_status
order by total_loan_cnt desc;

-- Grade-wise & Term-wise Charge-Off Analysis
select 
grade,term,
count(*) as total_loan_cnt,
sum(case when loan_status = 'Charged Off' then 1 else 0 end) as charged_off_loan_cnt,
round (
		sum(case when loan_status = 'Charged Off' then 1 else 0 end)/
        count(*)*100,2)
as 'Charge-Off Rate'
from accepted_loans
group by grade,term
order by grade asc, term asc;

-- Borrower Characteristics & Default Risk
-- Income Group-wise Charge-Off Analysis
with income_group as (
select
annual_inc,loan_status,
case
when annual_inc >= 100000 then 'High Income'
when annual_inc between 75000 and 100000 then 'Upper Middle Income'
when annual_inc between 50000 and 75000 then 'Middle Income'
when annual_inc between 30000 and 50000 then 'Lower Middle Income'
else 'Low Income'
end as IncomeGroup 
from accepted_loans
)
select
 IncomeGroup ,
 count(*) as total_loan_cnt,
 sum(case when loan_status = 'Charged Off' then 1 else 0 end) as charged_off_loan_cnt,
round (
		sum(case when loan_status = 'Charged Off' then 1 else 0 end)/
        count(*)*100,2)
as 'Charge-Off Rate'
from income_group
group by IncomeGroup;

-- DTI Group-wise Charge-Off Analysis
WITH dti_group AS (
    SELECT
        dti,
        loan_status,
        CASE
            WHEN dti > 40 THEN 'Extremely High DTI'
            WHEN dti > 30 AND dti <= 40 THEN 'Very High DTI'
            WHEN dti > 20 AND dti <= 30 THEN 'High DTI'
            WHEN dti > 10 AND dti <= 20 THEN 'Moderate DTI'
            ELSE 'Low DTI'
        END AS DTI_Range
    FROM accepted_loans
)
SELECT
    DTI_Range,
    COUNT(*) AS total_loan_cnt,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_loan_cnt,
    ROUND(
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*) * 100, 2
    ) AS `Charge-Off Rate`
FROM dti_group
GROUP BY DTI_Range;

-- Home Ownership-wise Charge-Off Analysis
select 
home_ownership,
count(*) as total_loans,
  SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_loan_cnt,
    ROUND(
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*) * 100, 2
    ) AS `Charge-Off Rate`
from accepted_loans 
group by home_ownership;

-- Employment Length-wise Charge-Off Analysis
select 
emp_length,
count(*) as total_loans,
  SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_loan_cnt,
    ROUND(
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*) * 100, 2
    ) AS `Charge-Off Rate`
from accepted_loans 
group by emp_length;

-- Loan Performance & Financial Exposure Analysis
-- Repayment Analysis
select
round(sum(total_pymnt),2) as total_payment_recevied,
round(sum(total_rec_prncp),2) as total_principal_repaid,
round(sum(total_rec_int),2) as total_int_repaid
from accepted_loans;

-- Outstanding & Recovery Analysis
SELECT
ROUND(SUM(out_prncp),2) as outstanding_principal,
round(sum(recoveries),2) as total_recoveries,
round(sum(funded_amnt),2) as total_funded_amt 
from accepted_loans;

-- Grade-wise Financial Performance
select
grade,
count(*) as total_loan_cnt,
round(sum(funded_amnt),2) as total_funded_amt,
round(sum(total_pymnt),2) as total_payment_recevied,
round(sum(total_rec_prncp),2) as total_principal_repaid,
round(sum(total_rec_int),2) as total_int_repaid,
ROUND(SUM(out_prncp),2) as outstanding_principal,
round(sum(recoveries),2) as total_recoveries
from accepted_loans
group by grade
order by grade asc;
