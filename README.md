# OTT Customer Churn Analysis

## Project Overview

This project focuses on analysing customer churn for an OTT subscription platform using Python, SQL and data analytics techniques.

The main objective is to understand why customers cancel their subscriptions, identify high-risk customer segments, analyse revenue loss and suggest strategies to improve customer retention.

## Project Objectives

- Calculate the overall customer churn rate.
- Analyse churn by subscription plan and contract type.
- Identify customer segments with high churn rates.
- Analyse monthly and annual subscription behaviour.
- Calculate revenue loss due to customer churn.
- Study relationships between customer complaints, support escalations and churn.
- Provide data-driven recommendations to improve customer retention.

## Tools & Technologies

- Python
- SQL
- SQLite
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

## Project Structure

```text
OTT-Customer-Churn-Analysis/
│
├── SQL/
│   └── churn_queries.sql
│
├── data/
│   └── customer_churn.db
│
├── notebook/
│   └── churn_analysiss.ipynb
│
└── README.md
```

## Project Files

### 1. Python Analysis

👉 **[Click Here to Open Jupyter Notebook](notebook/churn_analysiss.ipynb)**

The notebook contains:

- Data loading and cleaning
- Exploratory Data Analysis (EDA)
- Customer churn analysis
- Data visualization
- Business insights

### 2. SQL Queries

👉 **[Click Here to View SQL Queries](SQL/churn_queries.sql)**

SQL queries are used to:

- Retrieve customer information
- Analyse subscription details
- Calculate total customers
- Calculate churned customers
- Calculate overall churn rate
- Analyse churn by subscription plan
- Analyse churn by contract type
- Analyse customer support data

### 3. Database

👉 **[Click Here to View Customer Database](data/customer_churn.db)**

Database contains three main tables:

- `db_customer`
- `db_subscription`
- `db_support`

Note: SQLite database files are binary files, so GitHub may not display their contents directly. Download the file and open it using SQLite Explorer or DB Browser for SQLite.

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis (EDA)
- Python Programming
- SQL Query Writing
- Data Analysis
- Data Visualization
- Business Insights
- Database Management

## How to Run This Project

1. Clone or download this repository.
2. Install the required Python libraries:

```bash
pip install pandas numpy matplotlib seaborn
```

3. Install SQLite support if needed (Python usually includes sqlite3):

```bash
pip install jupyter
```

4. Open Jupyter Notebook:

```bash
jupyter notebook
```

5. Open `notebook/churn_analysiss.ipynb`.
6. Make sure the database path in the notebook points to the downloaded `data/customer_churn.db` file.
7. Run all notebook cells to explore the analysis.

## Author

**Sonu Kumar Jha**

BCA – Artificial Intelligence & Data Science

**GitHub:** [sonujha-ds](https://github.com/sonujha-ds)

---

If you find this project useful, feel free to explore the notebook and SQL queries.
