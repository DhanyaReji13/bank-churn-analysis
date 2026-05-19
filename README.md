# 🏦 Bank Customer Churn Analysis
### SQL · Python · Machine Learning · Power BI

> **Predicting and understanding why bank customers leave — and what to do about it.**

**Author:** Dhanya Das | Data Analyst | Frankfurt am Main, Germany
**LinkedIn:** [linkedin.com/in/s-dhanya-das](https://linkedin.com/in/s-dhanya-das)

---

## 📌 Business Problem

Customer churn is one of the most costly challenges in banking. Acquiring a new customer costs **5–7× more** than retaining an existing one. This project analyses **10,000 bank customers** across France, Germany, and Spain to:

- Identify **who** is most likely to churn and **why**
- Quantify the risk across customer segments
- Build a **predictive model** to flag at-risk customers before they leave
- Deliver **actionable business recommendations**

---

## 🔍 Key Findings

| Finding | Metric |
|---------|--------|
| Overall churn rate | **25.9%** (1 in 4 customers) |
| Highest churn country | **Germany — 36.1%** (vs 22.1% France) |
| Highest churn age group | **46–60 years — 36.0%** |
| Highest risk segment | **German females aged 46–60 — 48.1% churn** |
| Inactive member churn | **31.8%** vs 20.5% for active members |
| Customers with 3–4 products | Churn at **39–43%** (counter-intuitive) |
| High-value customers (>€100k) | **31.9%** churn — more than low-value |

---

## 📊 Visualisations

### Churn by Geography
![Churn by Geography](visuals/02_churn_by_geography.png)

### Churn by Age Group
![Churn by Age Group](visuals/03_churn_by_age.png)

### Germany Deep-Dive: Highest Risk Segment
![Germany Deep Dive](visuals/07_germany_deep_dive.png)

### Feature Importance — Gradient Boosting Model
![Feature Importance](visuals/09_feature_importance.png)

### ROC Curve — Model Comparison
![ROC Curve](visuals/10_roc_curve.png)

---

## 🤖 Machine Learning Results

| Model | AUC Score | 5-Fold CV AUC |
|-------|-----------|---------------|
| Random Forest | 0.6442 | 0.6525 |
| **Gradient Boosting** ✅ | **0.6478** | **0.6589** |

**Best Model:** Gradient Boosting
**Top 3 Predictors:** Age · Balance · Estimated Salary

> **Note:** AUC of ~0.65 reflects the inherent complexity of churn prediction on this dataset. The model successfully identifies high-risk segments and the analysis delivers clear business value even beyond the predictive score.

---

## 🗂️ Project Structure

```
bank-churn-analysis/
├── bank_churn.csv                    # Dataset (10,000 customers)
├── 01_sql_analysis.sql               # 8 SQL queries with business insights
├── 02_EDA_Analysis.ipynb             # Full exploratory analysis + 8 charts
├── 03_Churn_Prediction_Model.ipynb   # ML model: RF vs Gradient Boosting
├── visuals/                          # All generated charts (11 files)
│   ├── 01_churn_overview.png
│   ├── 02_churn_by_geography.png
│   ├── 03_churn_by_age.png
│   ├── 04_churn_by_products.png
│   ├── 05_active_vs_inactive.png
│   ├── 06_correlation_heatmap.png
│   ├── 07_germany_deep_dive.png
│   ├── 08_balance_distribution.png
│   ├── 09_feature_importance.png
│   ├── 10_roc_curve.png
│   └── 11_confusion_matrix.png
└── requirements.txt
```

---

## 🛠️ Tech Stack

| Layer | Tools |
|-------|-------|
| Data Querying | SQL (SQLite — compatible with PostgreSQL/MySQL) |
| Analysis | Python · Pandas · NumPy |
| Visualisation | Matplotlib · Seaborn |
| Machine Learning | Scikit-learn (Random Forest, Gradient Boosting) |
| Dashboard | Power BI |

---

## 💡 Business Recommendations

Based on the analysis, here are three specific, data-driven actions:

**1. Launch a Germany retention programme**
Germany churns at 36.1% vs 22.1% in France. German females aged 46–60 churn at **48.1%** — nearly 1 in 2. A targeted outreach programme (personalised offers, relationship manager calls) for this segment could retain hundreds of customers per year.

**2. Proactive re-engagement for inactive members**
Inactive members churn at 31.8% vs 20.5% for active ones — an **11.3 percentage point gap**. An automated re-engagement campaign triggered after 90 days of inactivity (e.g. personalised email, app notification) could meaningfully reduce churn.

**3. Review the multi-product strategy**
Customers with 3–4 products churn MORE (39–43%) than those with 2 products (21.1%). This suggests product complexity or poor fit may be driving dissatisfaction. A product satisfaction survey for high-product customers is recommended.

---

## 🚀 How to Run

```bash
# Clone the repo
git clone https://github.com/DhanyaReji13/bank-churn-analysis.git
cd bank-churn-analysis

# Install dependencies
pip install -r requirements.txt

# Run SQL analysis (produces results in terminal)
python run_sql.py

# Launch notebooks
jupyter notebook 02_EDA_Analysis.ipynb
jupyter notebook 03_Churn_Prediction_Model.ipynb
```

---

*Dhanya Das · Data Analyst · Frankfurt am Main · [LinkedIn](https://linkedin.com/in/s-dhanya-das) · [GitHub](https://github.com/DhanyaReji13)*
