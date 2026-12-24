# FinSight: Loan Default Risk & Portfolio Performance Analytics

*An end-to-end BFSI data analytics project using Python, MySQL and Power BI*

---

## Disclaimer

This project is based on historical LendingClub Accepted Loans data covering 2007–2018 Q4. It is developed for educational and portfolio demonstration purposes. The findings represent historical portfolio patterns and should not be interpreted as current lending market conditions, financial advice, or a standalone credit approval model.

---

## Project Overview

FinSight is an end-to-end Banking and Financial Services (BFSI) analytics project focused on understanding loan portfolio performance, identifying credit risk patterns, evaluating borrower characteristics and analyzing financial exposure.

The project uses a large historical LendingClub dataset containing more than 2.26 million loan records. The objective was to transform a complex dataset into meaningful business insights that help explain loan issuance trends, borrower risk, charge-off patterns, repayment performance and outstanding financial exposure.

The project follows a complete data analytics workflow, beginning with business requirement understanding and requirement-based column selection, followed by data cleaning using Python, SQL-based business analysis using MySQL, result validation and interactive dashboard development using Power BI.

The final outcome is a three-page interactive Power BI dashboard designed to present portfolio performance, credit risk and financial performance in a structured business-oriented format.

---

## My Thinking Process

Rather than starting directly with data cleaning or dashboard development, I first focused on understanding the business problem and identifying the information required to answer the relevant business questions.

The original dataset was extremely large, containing approximately 2.26 million records and 151 columns, with a raw CSV size of around 1.55 GB.

Instead of processing all 151 columns without a clear purpose, I first examined the available fields and mapped them against the project's analytical requirements.

Based on the business questions, I selected **only 35 relevant columns out of the original 151 columns**.

This reduced unnecessary data while retaining the information required for loan portfolio analysis, borrower profiling, credit risk assessment and financial performance analysis.

After selecting the relevant columns, I performed data cleaning and preparation using Python. The cleaned dataset was then imported into MySQL, where I performed structured SQL analysis across different business areas.

Finally, I validated the analytical results and developed a three-page interactive Power BI dashboard.

The focus throughout the project was not simply to process millions of records or calculate KPIs, but to understand what the data reveals about lending performance, borrower risk and financial exposure.

---

## Business Problem

Financial institutions need to continuously monitor their loan portfolios to understand lending performance, borrower repayment behaviour and potential credit risk.

A large loan portfolio may contain borrowers with different credit grades, income levels, repayment patterns and financial characteristics. Without structured analysis, it becomes difficult to identify which segments carry relatively higher risk and where financial exposure is concentrated.

The objective of this project is to analyze historical loan data and develop a consolidated view of:

- Loan portfolio growth and issuance trends.
- Borrower characteristics and loan distribution.
- Credit grade-wise and borrower-segment-wise charge-off patterns.
- The relationship between loan terms, FICO scores and DTI categories with observed credit risk.
- Principal repayment, interest received, recoveries and outstanding principal.
- Potential areas where additional portfolio monitoring may be required.

---

## Business Questions Answered

1. How has loan issuance changed over time?
2. What is the overall size and financial scale of the accepted loan portfolio?
3. Which borrower income groups and home ownership categories account for the largest loan volumes?
4. How does loan distribution vary across credit grades?
5. Which credit grades have the highest observed charge-off rates?
6. How does the charge-off rate differ between 36-month and 60-month loans?
7. How do borrower income, FICO scores and DTI categories relate to charge-off patterns?
8. Which borrower segments show relatively higher credit risk?
9. How much principal has been repaid, and how much outstanding principal remains?
10. Which credit grades contribute most to funded amounts, interest received and financial exposure?
11. How much has been recovered from charged-off loans?

---

## Key Findings & Business Insights

### 1. Overall Loan Portfolio Performance

| Metric | Result |
|---|---:|
| Total Accepted Loans | 2,260,666 |
| Total Funded Amount | $34.00 Billion |
| Average Loan Amount | $15,046.93 |
| Average Funded Amount | $15,041.66 |
| Average Interest Rate | 13.09% |

- The dataset contains more than 2.26 million accepted loans, representing a substantial historical lending portfolio.
- The total funded amount is approximately $34 billion.
- The year 2018 recorded the highest loan issuance, with 495,242 accepted loans and approximately $7.94 billion funded.
- 36-month loans account for 71.21% of accepted loans, while 60-month loans account for 28.79%.

**Business Insight:** The portfolio is predominantly composed of shorter-term loans, while the average interest rate of 13.09% indicates that borrowers were priced across different levels of credit risk.

### 2. Loan Term & Credit Risk Analysis

| Loan Term | Accepted Loans | Charge-Off Loans | Charge-Off Rate |
|---|---:|---:|---:|
| 36 Months | 1,609,753 | 163,252 | 10.14% |
| 60 Months | 650,913 | 105,307 | 16.18% |

- 60-month loans have a higher observed charge-off rate than 36-month loans.
- The difference is 6.04 percentage points.
- The 60-month charge-off rate is approximately 1.6 times the 36-month rate.

**Business Insight:** Longer-term loans represent a relatively higher-risk segment in this historical portfolio. Loan duration should therefore be considered alongside borrower credit quality and repayment capacity during risk assessment.

### 3. Credit Grade-wise Risk Analysis

| Credit Grade | Charge-Off Rate |
|---|---:|
| A | 3.28% |
| B | 7.92% |
| C | 13.18% |
| D | 18.82% |
| E | 26.57% |
| F | 34.67% |
| G | 37.48% |

- Grade A has the lowest observed charge-off rate at 3.28%.
- Grade G has the highest observed charge-off rate at 37.48%.
- Charge-off rates increase progressively across the credit grades from A to G.
- Average interest rates also increase across weaker credit grades, from 7.08% for Grade A to 28.07% for Grade G.

**Business Insight:** Credit grade is an important risk-segmentation dimension in this dataset. Weaker credit grades show substantially higher charge-off rates and higher average interest rates, highlighting the importance of differentiated credit risk monitoring.

### 4. Borrower Income & Risk Analysis

| Income Group | Charge-Off Rate |
|---|---:|
| Low | 14.08% |
| Lower Middle | 13.97% |
| Middle | 12.56% |
| Upper Middle | 11.05% |
| High | 8.92% |

- The Low income group has the highest charge-off rate among the defined income categories.
- The High income group has the lowest charge-off rate.
- Charge-off rates generally decline as income groups increase.

**Business Insight:** Borrower income appears to be an important segmentation factor for historical credit risk analysis. Lower-income segments show relatively higher charge-off rates, suggesting the need to evaluate repayment capacity alongside loan size and other credit indicators.

### 5. Debt-to-Income (DTI) Analysis

| DTI Category | Loans | Charge-Off Rate |
|---|---:|---:|
| Low | 408,634 | 8.97% |
| Moderate | 924,377 | 10.86% |
| High | 682,257 | 13.79% |
| Very High | 218,220 | 16.21% |
| Extremely High | 27,178 | 7.61% |

- The Very High DTI category records the highest charge-off rate at 16.21%.
- Low DTI borrowers have a charge-off rate of 8.97%.
- The Extremely High DTI category has a lower observed rate of 7.61%, despite having a smaller population of 27,178 loans.
- The relationship between DTI and charge-off rate is not consistently increasing across every category.

**Business Insight:** Higher DTI categories up to the Very High segment show increasing charge-off rates. However, the Extremely High category does not follow this trend. This highlights why segment-level results should be interpreted with population size and data distribution in mind rather than assuming a simple linear relationship.

### 6. FICO Score Comparison

| Loan Status | Average FICO Score |
|---|---:|
| Fully Paid | 700.26 |
| Charged Off | 689.85 |

- Fully Paid loans have a higher average FICO score than Charged-Off loans.
- The observed difference is approximately 10.41 points.

**Business Insight:** Credit scores help distinguish historical repayment patterns across loan outcomes. However, FICO scores should be evaluated alongside income, DTI, loan term and credit grade rather than used as the only indicator of credit risk.

### 7. Loan Status & Default Exposure

| Loan Status | Loans | Portfolio Share |
|---|---:|---:|
| Fully Paid | 1,076,749 | 47.63% |
| Current | 878,317 | 38.85% |
| Charged Off | 268,559 | 11.88% |
| Late (31–120 Days) | 21,467 | 0.95% |
| Grace Period | 8,436 | 0.37% |
| Late (16–30 Days) | 4,349 | 0.19% |

- Fully Paid loans represent the largest completed loan-status category.
- Current loans account for 38.85% of the total accepted portfolio.
- 268,559 loans are classified as Charged Off, representing 11.88% of all accepted loans.

**Business Insight:** The portfolio contains a substantial number of currently active loans alongside completed and charged-off loans. Therefore, current outstanding exposure and historical charge-offs should be monitored separately when evaluating portfolio performance.

### 8. Financial Performance & Exposure

| Financial Metric | Result |
|---|---:|
| Total Payments Received | $27.31 Billion |
| Total Principal Repaid | $21.49 Billion |
| Total Interest Received | $5.50 Billion |
| Outstanding Principal | $9.51 Billion |
| Total Recoveries | $325.26 Million |

- Approximately $21.49 billion in principal has been repaid.
- Interest received totals approximately $5.50 billion.
- Outstanding principal remains approximately $9.51 billion.
- Recoveries from charged-off loans total approximately $325.26 million.
- Grade C contributes the highest funded amount at approximately $9.77 billion and also has the highest interest received at approximately $1.71 billion.

**Business Insight:** The portfolio has a substantial amount of outstanding principal, making repayment monitoring an important part of financial performance analysis. Grade-level exposure analysis also helps identify where a significant portion of funded capital and outstanding balances are concentrated.

*Note: Interest received is not equivalent to net profit, and outstanding principal does not necessarily represent overdue or bad debt.*

---

## Business Recommendations

Based on the analytical findings, the following business actions could be considered:

### 1. Strengthen Credit Risk Monitoring Across Weaker Grades

Grades E, F and G show substantially higher charge-off rates than Grades A and B.

**Recommendation:**
- Introduce closer monitoring of higher-risk credit-grade segments.
- Review borrower affordability and repayment capacity before lending.
- Monitor charge-off trends separately across each credit grade.
- Evaluate whether risk-based pricing adequately reflects observed historical risk.

**Expected Business Value:** Better visibility into higher-risk lending segments and more informed credit portfolio monitoring.

### 2. Review Long-Term Loan Risk

60-month loans have a charge-off rate of 16.18%, compared with 10.14% for 36-month loans.

**Recommendation:**
- Apply additional affordability checks to longer-term loan applications.
- Monitor repayment performance separately by loan term.
- Evaluate whether longer repayment periods require different risk controls.

**Expected Business Value:** Improved visibility into the risk associated with different loan durations.

### 3. Improve Borrower Affordability Assessment

Lower-income borrowers and borrowers in higher DTI categories show relatively higher charge-off rates in several segments.

**Recommendation:**
- Evaluate annual income together with existing debt obligations.
- Use DTI and FICO scores alongside credit grades.
- Review borrower affordability before determining suitable loan amounts.
- Monitor the Very High DTI segment more closely.

**Expected Business Value:** More comprehensive assessment of borrower repayment capacity.

### 4. Monitor Outstanding Principal & Financial Exposure

The portfolio has approximately $9.51 billion in outstanding principal.

**Recommendation:**
- Track outstanding principal by credit grade and loan term.
- Monitor repayment trends over time.
- Separate current principal exposure from charged-off loan balances.
- Regularly review recoveries from charged-off loans.

**Expected Business Value:** Better visibility into the distribution of outstanding financial exposure and repayment performance.

### 5. Establish Grade-wise Portfolio Monitoring

Grade C contributes the highest funded amount, while weaker grades show significantly higher charge-off rates.

**Recommendation:**
- Monitor funded amounts and charge-off rates together.
- Track the concentration of outstanding principal across credit grades.
- Compare the risk profile of different grades over time.
- Investigate changes in grade-level portfolio composition.

**Expected Business Value:** A more balanced understanding of portfolio volume, credit risk and financial exposure.

### 6. Improve Recovery Monitoring

Total recoveries are approximately $325.26 million.

**Recommendation:**
- Track recoveries across different credit grades.
- Compare recovery amounts with charged-off loan volumes.
- Monitor changes in recovery performance over time.
- Identify segments that may require further recovery analysis.

**Expected Business Value:** Better understanding of financial recovery patterns and charged-off portfolio exposure.

### 7. Build Continuous Portfolio Risk Reporting

**Recommendation:**
- Monitor charge-off rates, outstanding principal and repayment performance regularly.
- Use interactive dashboards to compare borrower and loan segments.
- Review changes in credit risk across loan grades and terms.
- Establish consistent KPI definitions for periodic portfolio reporting.

**Expected Business Value:** Faster identification of changing risk patterns and more informed portfolio-level decisions.

*These recommendations are based on historical descriptive analysis. They represent areas for further investigation and do not establish causal relationships or guarantee future credit outcomes.*

---

## Data Source & Dataset Description

The project uses the historical LendingClub Accepted Loans dataset covering 2007–2018 Q4.

### Original Dataset

| Attribute | Details |
|---|---:|
| Original Records | 2,260,701 |
| Original Columns | 151 |
| Raw CSV Size | Approximately 1.55 GB |

### Requirement-Based Column Selection

The original dataset contained 151 columns. After examining the project requirements and analytical objectives, only 35 relevant columns were selected.

The selected columns covered:

| Data Area | Analytical Purpose |
|---|---|
| Loan Information | Loan amount, funded amount, term and issue date |
| Borrower Profile | Annual income, employment length and home ownership |
| Credit Profile | Credit grade, sub-grade and FICO scores |
| Financial Information | Interest rate, installment, DTI and revolving utilization |
| Loan Performance | Loan status, repayment, principal and recoveries |

This approach avoided processing unnecessary columns while preserving the information required for the project's business analysis.

### Final Cleaned Dataset

| Attribute | Details |
|---|---:|
| Final Records | 2,260,666 |
| Selected Columns | 35 |
| Cleaned CSV Size | Approximately 492 MB |
| Duplicate Loan IDs | 0 |
| Duplicate Full Records | 0 |

The original dataset was reduced from 151 columns to 35 relevant columns while retaining more than 2.26 million loan records for analysis.

---

## Data Cleaning & Preparation

Python and Pandas were used for data exploration, selection and cleaning.

The data preparation process included:

- Examining the original dataset structure and column information.
- Selecting 35 relevant columns based on business requirements.
- Removing 33 footer/summary records.
- Removing 2 records containing negative DTI values.
- Converting date columns into appropriate datetime formats.
- Converting loan term values into numeric format (36 and 60 months).
- Handling missing values using selective imputation strategies.
- Replacing missing employment-length values with "Unknown".
- Applying median imputation to selected numeric columns.
- Checking duplicate loan IDs and duplicate full records.
- Investigating unusual revolving utilization values above 100 without automatically removing them.

### Data Quality Results

- 35 relevant columns selected from 151 original columns.
- 35 records removed during cleaning.
- 2,260,666 records retained in the final cleaned dataset.
- Zero duplicate loan IDs.
- Zero duplicate full records.
- Unusual revolving utilization values retained for investigation rather than removed without justification.

The final cleaned dataset was prepared for structured SQL analysis.

---

## SQL Analysis – MySQL

After data preparation, the cleaned dataset was imported into MySQL for structured business analysis.

The analysis was organized into five major areas:

### 1. Loan Portfolio Analysis

- Total accepted loans.
- Total funded amount.
- Average loan amount and interest rate.
- Year-wise and month-wise loan issuance trends.
- Loan term distribution.
- Loan status distribution.

### 2. Borrower Profile Analysis

- Income group-wise loan distribution.
- Home ownership analysis.
- Employment length analysis.
- Income verification status.
- Average loan amount across borrower segments.

### 3. Credit Risk Analysis

- Credit grade-wise charge-off rates.
- Loan term-wise charge-off rates.
- Income group-wise charge-off rates.
- FICO score comparison.
- DTI category-wise charge-off analysis.

### 4. Default & Delinquency Analysis

- Loan status distribution.
- Charge-off patterns across credit grades.
- Risk comparison across borrower segments.
- Identification of relatively higher-risk loan categories.

### 5. Financial Performance Analysis

- Total payments received.
- Total principal repaid.
- Total interest received.
- Outstanding principal.
- Recoveries.
- Grade-wise financial exposure.

SQL concepts used included joins, aggregations, CASE statements, conditional calculations, date functions, grouping and analytical queries.

---

## Data Validation & Preparation

After importing the cleaned dataset into MySQL, validation checks were performed to ensure data consistency.

The validation process included:

- Verifying the imported record count.
- Checking duplicate loan IDs.
- Checking duplicate full records.
- Confirming the final table structure and column data types.
- Cross-checking important aggregate metrics.
- Comparing selected SQL results with dashboard calculations.

The imported MySQL table contained 2,260,666 records, matching the final cleaned dataset.

Selected analytical outputs were also validated against the Power BI dashboard to maintain consistency in reported KPIs and charge-off calculations.

---

## Project Workflow

**Step 1 — Business Requirement Understanding**

Identified the business problem, project objectives, analytical scope and key business questions.

**Step 2 — Dataset Exploration & Column Selection**

Explored the original 151-column dataset containing more than 2.26 million records and selected 35 relevant columns based on the defined business requirements.

**Step 3 — Data Cleaning & Preparation**

Used Python and Pandas to clean the selected data, handle missing values, convert data types and perform duplicate checks.

**Step 4 — MySQL Data Import & Validation**

Imported the cleaned dataset into MySQL and validated record counts, duplicates and data consistency.

**Step 5 — SQL Business Analysis**

Performed structured analysis covering loan portfolio performance, borrower profiles, credit risk, default patterns and financial exposure.

**Step 6 — Result Validation**

Cross-checked important SQL calculations and dashboard KPIs to ensure consistency.

**Step 7 — Power BI Dashboard Development**

Developed a three-page interactive dashboard with business KPIs, risk analysis, financial metrics and interactive filtering.

**Step 8 — Documentation & Publishing**

Prepared project documentation, analytical reports and published the project deliverables on GitHub.

---

## Dashboard Structure

The Power BI dashboard consists of three interactive pages.

### Page 1 — Loan Portfolio Overview

Provides an overview of portfolio size, loan issuance trends and loan distribution.

**Key KPIs:**
- Total Accepted Loans
- Total Funded Amount
- Average Loan Amount
- Average Interest Rate

**Visualizations:**
- Year-wise Loan Issuance Trend
- Month-wise Loan Issuance Trend
- Loan Status Distribution
- Loan Term Distribution
- Loan Purpose Distribution

### Page 2 — Credit Risk Analysis

Focuses on identifying historical credit risk patterns across borrower and loan segments.

**Key KPIs:**
- Charged-Off Loans
- Charge-Off Rate
- Average FICO Score of Charged-Off Loans
- Highest Grade Charge-Off Rate

**Visualizations:**
- Grade-wise Charge-Off Rate
- Loan Term-wise Charge-Off Rate
- Income Group-wise Charge-Off Rate
- FICO Score Comparison
- DTI Category-wise Charge-Off Rate

### Page 3 — Financial Performance

Focuses on principal repayment, interest received, outstanding principal and recoveries.

**Key KPIs:**
- Total Payments Received
- Total Principal Repaid
- Total Interest Received
- Outstanding Principal

**Visualizations:**
- Grade-wise Funded Amount
- Principal Repaid vs Outstanding Principal
- Grade-wise Interest Received
- Grade-wise Recoveries

The dashboard includes interactive slicers, chart tooltips and page navigation to support detailed exploration of portfolio performance.

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and cleaning |
| Pandas | Data manipulation and preparation |
| Jupyter Notebook | Python development environment |
| MySQL | Data storage and structured analysis |
| SQL | Business queries and KPI calculations |
| Power BI Desktop | Interactive dashboard development |
| DAX | Dashboard measures and KPI calculations |
| Microsoft Excel | Selected result validation |
| Git & GitHub | Version control and project publishing |
| Git LFS | Hosting large project files |

---

## Core Concepts Demonstrated

- Business requirement understanding and analytical scoping.
- Large dataset exploration and requirement-based column selection.
- Data cleaning and missing-value handling.
- Data type conversion and data quality checks.
- Python and Pandas data preparation.
- MySQL data import and validation.
- SQL aggregations and conditional calculations.
- Date-based and category-based analysis.
- Credit risk segmentation.
- Charge-off rate and portfolio exposure analysis.
- Borrower income and DTI analysis.
- FICO score comparison.
- Financial performance and repayment analysis.
- KPI development using DAX.
- Interactive Power BI dashboard design.
- Business insight generation and data-driven recommendations.

---

## Repository Structure

```text
FinSight-Loan-Risk-Analytics/
│
├── FinSight_Raw_Dataset.zip
├── FinSight_Cleaned_Dataset.zip
├── FinSight_Complete_SQL_Analysis.sql
├── FinSight_Business_Requirements_Document.pdf
├── FinSight_Data_Cleaning_Report.pdf
├── FinSight_Dashboard.pdf
├── Finsight Dashbaord.pbix
└── README.md
```

*The Power BI file is currently retained under its original filename in the repository.*

---

## How to Reproduce This Project

1. Clone or download this repository.
2. Extract the raw and cleaned dataset ZIP files as required.
3. Review the Business Requirements Document and Data Cleaning Report.
4. Use the cleaned dataset for MySQL analysis.
5. Create a MySQL database and import the cleaned CSV.
6. Execute the SQL analysis script to reproduce the business queries.
7. Open the Power BI dashboard in Power BI Desktop.
8. Update the local data source connection if required and refresh the report.

*Note: The cleaned dataset is already included, so repeating the Python cleaning process is optional if the objective is to reproduce the SQL analysis and dashboard.*

---

## Project Limitations

- The dataset covers historical LendingClub loans from 2007–2018 Q4 and does not represent current lending market conditions.
- The analysis is descriptive and does not establish that a particular borrower characteristic causes a loan to be charged off.
- Charge-off rates are calculated using accepted loan records as the denominator; they should be interpreted in the context of the dataset's historical loan-status distribution.
- Current loans may not yet have reached their final repayment outcome.
- DTI categories are descriptive segments, and the Extremely High DTI category has a comparatively smaller population than the other categories.
- Outstanding principal represents remaining principal balances and should not automatically be interpreted as overdue or defaulted debt.
- Interest received is not equivalent to net profit because operating costs, funding costs and other expenses are not included.
- The analysis does not include a predictive machine learning model or a production credit-scoring system.

---

## Conclusion

FinSight demonstrates an end-to-end data analytics workflow, beginning with a large and complex dataset and transforming it into structured business analysis and interactive reporting.

A key part of the project was identifying the relevant information within 151 original columns and selecting only 35 columns according to the business requirements, while retaining more than 2.26 million loan records.

Through Python-based data preparation, MySQL analysis and Power BI dashboard development, the project explores historical lending patterns, borrower characteristics, credit risk, repayment performance and financial exposure.

The analysis highlights how credit grades, loan terms, borrower income and DTI categories can reveal differences in observed charge-off patterns and why portfolio performance should be evaluated across multiple dimensions.

**The objective was not simply to analyze millions of loan records, but to convert a large dataset into meaningful business insights, identify higher-risk portfolio segments and translate analytical findings into practical recommendations.**

---

**Project:** FinSight – Loan Default Risk & Portfolio Performance Analytics

**Domain:** Banking & Financial Services (BFSI)

**Tools:** Python | Pandas | MySQL | SQL | Power BI | DAX | Excel | GitHub
