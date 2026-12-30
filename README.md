# 📊 OTT Customer Churn Analysis

## 📌 Project Overview

This project focuses on analyzing customer churn for an OTT subscription platform using Python, SQL, SQLite and data analytics techniques.

The main objective is to understand why customers cancel their subscriptions, identify high-risk customer segments, analyze revenue loss and suggest strategies to improve customer retention.

## 🎯 Project Objectives

- Calculate the overall customer churn rate.
- Analyze churn by subscription plan and contract type.
- Identify customer segments with high churn rates.
- Analyze monthly and annual subscription behaviour.
- Calculate revenue loss due to customer churn.
- Study the relationship between customer complaints, support escalations and churn.
- Provide data-driven recommendations to improve customer retention.

## 🛠️ Tools & Technologies

- Python
- SQL
- SQLite
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

## 📂 Project Structure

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
│   └── churn_analysis.ipynb
│
└── README.md
```

## 📓 Project Files

### 1. Python Analysis

[👉 Click Here to Open Jupyter Notebook](notebook/churn_analysis.ipynb)

The notebook contains:
- Data loading and cleaning
- Exploratory Data Analysis (EDA)
- Customer churn analysis
- Data visualization
- Business insights

### 2. SQL Queries

[👉 Click Here to View SQL Queries](SQL/churn_queries.sql)

SQL queries are used to:
- Retrieve customer information
- Analyze subscription details
- Calculate total customers
- Calculate churned customers
- Calculate overall churn rate
- Analyze churn by plan and contract type
- Analyze customer complaints and escalations

### 3. SQLite Database

[👉 Click Here to View Customer Database](data/customer_churn.db)

The SQLite database contains three main tables:

- `db_customer`
- `db_subscription`
- `db_support`

Note: The database is a binary file, so GitHub will not display its contents as normal text. Download it and open it using SQLite Explorer or another SQLite database viewer.

## ⚙️ Installation & How to Run

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Install Required Libraries

```bash
pip install pandas numpy matplotlib seaborn
```

### Step 3: Install Jupyter Notebook

```bash
pip install notebook
```

### Step 4: Open Jupyter Notebook

```bash
jupyter notebook
```

### Step 5: Open the Project Notebook

Open:

`notebook/churn_analysis.ipynb`

### Step 6: Set the Database Path

Make sure the notebook uses the correct relative database path:

```python
import sqlite3

conn = sqlite3.connect("../data/customer_churn.db")
```

### Step 7: Run the Notebook

Run the notebook cells one by one to explore the analysis and results.

## 📈 Skills Demonstrated

- Exploratory Data Analysis (EDA)
- Data Cleaning
- SQL Query Writing
- SQLite Database Management
- Python Programming
- Data Visualization
- Customer Churn Analysis
- Business Insights
- Data-Driven Decision Making

## 💡 Business Insights

This project helps understand customer behaviour, identify possible reasons for subscription cancellations and discover customer segments that may require better retention strategies.

## 👨‍💻 Author

**Sonu Kumar Jha**

BCA – Artificial Intelligence & Data Science

**GitHub:** [sonujha-ds](https://github.com/sonujha-ds)

**Project:** OTT Customer Churn Analysis

---

⭐ If you find this project useful, feel free to explore the notebook and SQL queries.
