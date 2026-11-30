# Capstone-DAM
# 🍔 Zomato Food Delivery – Operations Analytics

### Analysis of Factors Affecting Food Delivery Time and Operational Efficiency

## 📌 Project Overview
This project analyses factors affecting food delivery time using the Zomato Food Delivery Operations dataset. It combines Python, machine learning, statistical analysis and SQL to identify operational patterns and suggest improvements.

## 🎯 Business Problem
Understanding how traffic, weather, vehicle conditions and delivery workload are associated with longer delivery times.

**Key Question:** Which operational factors influence delivery time, and how can delivery efficiency be improved?

## 🎯 Project Objectives
- Analyse delivery-time patterns.
- Identify missing values, duplicates and data-quality issues.
- Perform EDA, visualisation and correlation analysis.
- Build a Multiple Linear Regression model.
- Apply Principal Component Analysis (PCA).
- Perform SQL-based operational analysis.
- Develop data-driven business recommendations.

## 📂 Dataset Information
- **Dataset:** Zomato Delivery Operations Analytics
- **Source:** [Kaggle Dataset](https://www.kaggle.com/datasets/saurabhbadole/zomato-delivery-operations-analytics-dataset)
- **Records:** 45,584
- **Columns:** 20
- **Target Variable:** `Time_taken (min)`

**Important Features:** Delivery_person_Age, Delivery_person_Ratings, Weather_conditions, Road_traffic_density, Vehicle_condition, Type_of_vehicle, multiple_deliveries, Type_of_order and City.

## 🛠️ Tools & Technologies
- Python, Pandas, NumPy
- Matplotlib, Seaborn
- Scikit-learn
- Google Colab
- SQLiteOnline

## 🔍 Project Methodology

1. **Data Cleaning:** Missing values, duplicates, invalid values and outlier detection using IQR.
2. **EDA:** Descriptive statistics and traffic, weather, city, vehicle and workload analysis.
3. **Visualisation:** Histograms, boxplots, bar charts, scatterplots and correlation heatmap.
4. **Multiple Linear Regression:** Predictive modelling using numerical and categorical variables.
5. **PCA:** Dimensionality reduction using four standardised numerical predictors.
6. **SQL Analysis:** SELECT, WHERE, GROUP BY, ORDER BY, aggregate functions, CASE, subqueries, HAVING, CREATE TABLE and INNER JOIN.

## 📊 Model Performance

| Metric | Result |
|---|---:|
| R-squared | 0.5507 |
| Adjusted R-squared | 0.5497 |
| MAE | 4.9928 min |
| RMSE | 6.2955 min |

The model explains approximately 55.07% of the variation in test-set delivery times.

**PCA Results:** Four components explain 100% of the variance; the first three explain approximately 78.86%.

## 📈 Key Findings

**Average Delivery Time by Traffic**

| Traffic | Average Time |
|---|---:|
| Jam | 31.18 min |
| High | 27.24 min |
| Medium | 26.70 min |
| Low | 21.27 min |

- Jam traffic takes approximately 9.91 minutes longer than Low traffic on average.
- Jam–Fog–Motorcycle deliveries recorded an average of 37.48 minutes across 1,408 records.

These are observed associations, not proof of causation.

## 💡 Business Recommendations
1. Improve traffic-aware route planning.
2. Monitor weather conditions.
3. Optimise delivery-person workload and order batching.
4. Improve vehicle allocation.
5. Monitor delivery performance through analytics dashboards.

## 📁 Repository Structure

```text
Zomato-Food-Delivery-Analytics/
│
├── README.md
├── notebooks/
│   └── DAP_Major_Capstone.ipynb
├── data/
│   └── README.md
├── reports/
│   └── Capstone_Final_Report.docx
├── visualizations/
│   ├── delivery_time_distribution.png
│   ├── traffic_analysis.png
│   ├── weather_analysis.png
│   └── correlation_heatmap.png
└── sql/
    └── SQL_Analysis.sql
```

*Add only files actually uploaded. Check dataset licensing before redistributing the CSV.*

## 📈 Conclusion
The project demonstrates how Python, machine learning and SQL can support food delivery operations analysis. Findings highlight traffic density as an important factor associated with delivery time and provide insights for better dispatch planning and operational efficiency.

## 👨‍💻 Project Information
- **Domain:** Operations – Food Delivery
- **Course:** Data Analytics using Python
- **Project Type:** Major Capstone Project
- **Author:** [Your Name]
- **Roll Number:** [Your Roll Number]

*Academic project. AI assistance was used for selected planning, coding support, debugging and documentation. Results should be interpreted considering dataset limitations.*
