

# FinSight | Loan Risk & Portfolio Analytics

**BFSI Analytics | Python • MySQL • SQL • Power BI**

Analyzed **2.26 million+ loan records** to identify credit risk patterns, evaluate portfolio performance and support better lending-risk decisions.

## Portfolio at a Glance

| Key Metric | Result |
|:---|---:|
| Total Loans | **2.26 Million** |
| Funded Amount | **$34.00 Billion** |
| Charge-Off Rate | **11.88%** |
| Outstanding Principal | **$9.51 Billion** |
| Interest Received | **$5.50 Billion** |
| Total Recoveries | **$325.26 Million** |

## Key Insights & Business Decisions

**1. Credit Grade Risk**

<text color="secondary" size="sm">Grade A vs Grade G</text>

<text weight="semibold" size="xl" color="success">3.28%</text>
<text color="secondary" size="xs">Grade A charge-off rate</text>

<text weight="semibold" size="xl" color="danger">37.48%</text>
<text color="secondary" size="xs">Grade G charge-off rate</text>

**Insight:** Grade G has approximately 11.4× the charge-off rate of Grade A.

**Decision:** Apply stricter affordability checks and closer risk monitoring to weaker credit grades.

---

**2. Loan Term Risk**

| 36 Months | 60 Months |
|---:|---:|
| 10.14% | **16.18%** |

**Insight:** Longer-term loans have a 6.04 percentage-point higher charge-off rate.

**Decision:** Review repayment capacity and lending exposure before extending longer-term loans.

---

**3. Borrower Risk**

| Segment | Charge-Off Rate |
|---|---:|
| Low Income | 14.08% |
| High Income | 8.92% |
| Low DTI | 8.97% |
| Very High DTI | **16.21%** |

**Insight:** Very High DTI borrowers show a higher charge-off rate than Low DTI borrowers.

**Decision:** Evaluate income, existing debt obligations and credit profile together during borrower assessment.

---

**4. Financial Exposure**

<text color="secondary" size="xs">OUTSTANDING PRINCIPAL</text>
<title size="2xl" color="default" tabularNums>$9.51 Billion</title>

<text color="secondary" size="xs">TOTAL RECOVERIES</text>
<title size="2xl" color="default" tabularNums>$325.26 Million</title>

**Insight:** The portfolio has significant remaining principal exposure alongside recoveries from charged-off loans.

**Decision:** Monitor outstanding balances by credit grade and loan term, and track recovery performance separately.

## Power BI Dashboard

Three interactive pages covering:

- **Portfolio Overview** – Loan growth, funding and loan distribution.
- **Credit Risk Analysis** – Grade, term, income, FICO and DTI risk.
- **Financial Performance** – Repayment, interest, outstanding principal and recoveries.

## Tools & Technologies

Python | Pandas | MySQL | SQL | Power BI | DAX | Excel | GitHub

## Project Outcome

Converted 2.26M+ loan records into measurable credit-risk and financial insights, identifying higher-risk segments and supporting more informed portfolio monitoring decisions.

*Data: Historical LendingClub Accepted Loans, 2007–2018 Q4. Descriptive analytics project; not a predictive credit-scoring model.*

