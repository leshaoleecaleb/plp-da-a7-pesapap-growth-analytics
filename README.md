# PesaPap Fintech Growth Analytics

## Project Overview

This project analyses user growth, transaction performance, customer behaviour, and signup conversion for PesaPap, a fictional Kenyan digital payments startup.

The analysis uses Python, Pandas, SQLite, SQL, and statistical testing to identify growth opportunities and evaluate a simplified signup experience.

## Project Objectives

- Validate user signup and transaction dates.
- Measure key business performance indicators (KPIs).
- Analyse customer activity using RFM segmentation.
- Measure monthly cohort retention.
- Evaluate the signup experiment between Group A and Group B.
- Provide data-driven recommendations for the Head of Growth.

## Project Structure

```text
plp-da-a7-pesapap-growth-analytics/
├── README.md
├── generate_data.py
├── pesapap_analysis.ipynb
├── requirements.txt
├── .gitignore
├── sql/
│   └── queries.sql
└── reports/
    └── growth_memo.md
```

Generated CSV files and the SQLite database are excluded from Git tracking.

## Dataset Tables

### 1. Users

| Column | Description |
|---|---|
| user_id | Unique identifier (Primary Key) |
| signup_date | Registration date |
| county | User's county |
| acquisition_channel | User acquisition channel |

### 2. Transactions

| Column | Description |
|---|---|
| txn_id | Unique transaction identifier (Primary Key) |
| user_id | User identifier (Foreign Key to users.user_id) |
| txn_date | Transaction date |
| product | Payment product |
| amount | Transaction amount in KES |

### 3. Experiment

| Column | Description |
|---|---|
| user_id | User identifier (Primary Key and Foreign Key to users.user_id) |
| group | Experiment group: A or B |
| converted | Conversion outcome: 0 or 1 |

## Data Validation

The analysis identified 3,737 transactions dated before the corresponding user's signup date. These were excluded from valid transaction analysis using a SQLite view named `valid_transactions`.

The resulting dataset contained 8,263 valid transactions.

## Key Findings

| Metric | Result |
|---|---:|
| Registered users | 3,000 |
| Valid transactions | 8,263 |
| Valid transaction value | KES 10,956,778 |
| Average transaction value | KES 1,326 |
| Active users | 2,716 |
| Activation rate | 90.53% |
| Group A conversion | 10.46% |
| Group B conversion | 13.81% |
| Relative conversion lift | 31.96% |

Group B recorded a statistically significant conversion improvement over Group A (chi-square p-value = 0.0052).

## Tools and Technologies

- Python
- Pandas
- NumPy
- SQLite
- SQL
- SciPy
- Google Colab
- Jupyter Notebook

## How to Run

1. Clone or download this repository.
2. Install the required Python libraries:

```bash
pip install -r requirements.txt
```

3. Open `pesapap_analysis.ipynb` in Google Colab or Jupyter Notebook.
4. Run the notebook from the first cell to the last cell.
5. The notebook generates the datasets, creates the SQLite database, runs SQL queries, and performs the analysis.

## Headline Recommendation

PesaPap should proceed with a controlled rollout of the simplified signup experience (Group B), while monitoring conversion, activation, and valid transaction performance.

The company should also investigate the pre-signup transaction date issue and focus re-engagement efforts on inactive and At Risk customers.

## Project Author

Data Analytics Project — PLP Academy

Repository: `plp-da-a7-pesapap-growth-analytics`