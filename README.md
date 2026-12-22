<div align="center">
 
<img src="assets/banner.svg" alt="E-Commerce Sales Data Analyzer Banner" width="100%">
 
# 🛒 E-Commerce Sales Data Analyzer
 
### A Python Data Science project to turn raw online sales data into business insights
 
![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-150458?style=for-the-badge&logo=pandas&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-Numerical-013243?style=for-the-badge&logo=numpy&logoColor=white)
![Matplotlib](https://img.shields.io/badge/Matplotlib-Visualization-11557C?style=for-the-badge)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?style=for-the-badge&logo=jupyter&logoColor=white)
![License](https://img.shields.io/badge/License-Educational-green?style=for-the-badge)
 
[Overview](#-project-overview) •
[Objectives](#-project-objectives) •
[Dataset](#-dataset-information) •
[Structure](#-project-structure) •
[Calculations](#-key-calculations) •
[Installation](#-installation--usage) •
[Reports](#-reports--charts) •
[Author](#-author)
 
</div>
 
---
 
## 📌 Project Overview
 
The **E-Commerce Sales Data Analyzer** is an end-to-end **Data Science** project built with **Python**. It uses **Pandas**, **NumPy**, **Matplotlib**, **MySQL**, and **Scikit-learn** to clean raw sales data, analyze sales performance, understand customer behavior, calculate profit, and generate business reports with actionable recommendations.
 
> **Note:** The dataset is a sample dataset created for learning and practice. It does not represent real company transactions.
 
---
 
## 🎯 Project Objectives
 
- Load and understand e-commerce sales data
- Clean missing values and duplicate records
- Analyze overall sales and order performance
- Find product-wise and category-wise sales
- Study monthly sales trends
- Analyze customer and city performance
- Create charts to present sales insights
- Calculate discounts, costs, and profit
- Generate final business reports and recommendations
- Store cleaned data in MySQL and analyze it with SQL
- Predict Net Sales using Linear Regression
 
---
 
## 📂 Dataset Information
 
The sample dataset contains **1,000 order records** with the following columns:
 
| Column | Description |
|---|---|
| `Order_ID` | Unique order identifier |
| `Order_Date` | Date of the order |
| `Customer_ID` | Customer identifier |
| `City` | Customer city |
| `Product` | Product name |
| `Category` | Product category |
| `Quantity` | Quantity ordered |
| `Unit_Price` | Selling price per unit |
| `Unit_Cost` | Cost per unit |
| `Discount_Percent` | Discount percentage |
| `Payment_Mode` | Payment method |
| `Order_Status` | Completed, Cancelled, or Returned |
 
---
 
## 🛠️ Technologies Used
 
| Technology | Purpose |
|---|---|
| **Python** | Core programming language |
| **Pandas** | Data loading, cleaning, and analysis |
| **NumPy** | Numerical operations |
| **Matplotlib** | Data visualization |
| **MySQL** | Database storage and SQL queries |
| **Scikit-learn** | Linear Regression model |
| **Jupyter Notebook** | Interactive analysis |
| **VS Code** | Code editor |
 
---
 
## 🗂️ Project Structure
 
```text
04_Ecommerce_Sales_Analyzer/
│
├── assets/
│   └── banner.png
│
├── data/
│   ├── ecommerce_sales_dataset.csv
│   └── cleaned_sales.csv
│
├── charts/
│
├── reports/
│
├── src/
│   └── sales_analyzer.ipynb
│
├── README.md
├── PROJECT_TASKS.md
├── requirements.txt
└── LICENSE
```
 
---
 
## 🔍 Analysis Tasks
 
| # | Task |
|:-:|---|
| 1 | Data Loading and Understanding |
| 2 | Data Cleaning |
| 3 | Basic Sales Statistics |
| 4 | Product-wise Sales Analysis |
| 5 | Category-wise Sales Analysis |
| 6 | Monthly Sales Analysis |
| 7 | Customer Analysis |
| 8 | City-wise Sales Analysis |
| 9 | Sales Data Visualization |
| 10 | Profit and Discount Analysis |
| 11 | Advanced Sales Insights and Final Reports |
| 12 | Project Documentation and GitHub |
| 13 | MySQL Database |
| 14 | Linear Regression |
 
The detailed task list is available in [`PROJECT_TASKS.md`](PROJECT_TASKS.md).
 
---
 
## 🧮 Key Calculations
 
| Metric | Formula |
|---|---|
| **Gross Sales** | `Quantity × Unit Price` |
| **Discount Amount** | `Gross Sales × Discount Percent / 100` |
| **Net Sales** | `Gross Sales − Discount Amount` |
| **Total Cost** | `Quantity × Unit Cost` |
| **Profit** | `Net Sales − Total Cost` |
| **Profit Percentage** | `(Profit / Net Sales) × 100` |
| **Average Order Value (AOV)** | `Completed Order Net Sales / Number of Completed Orders` |
 
---
 
## ⚙️ Installation & Usage
 
**1. Clone the repository**
 
```bash
git clone https://github.com/<your-username>/<repository-name>.git
cd <repository-name>
```
 
**2. Install the required libraries**
 
```bash
pip install -r requirements.txt
```
 
**3. Add the dataset**
 
Place the dataset file inside the `data/` folder as `data/ecommerce_sales_dataset.csv`.
 
**4. Start MySQL Server**

Task 13 connects to MySQL on `localhost` with the user `root` and asks for your password.

**5. Run the project**

Open `notebooks/sales_analyzer.ipynb` and click **Run All**.
 
---
 
## 📊 Reports & Charts
 
Generated reports are saved in the `reports/` folder and visualizations in the `charts/` folder.
 
**Reports**
 
- Overall business performance
- Product-wise sales and profit
- Category-wise profit
- Customer insights
- City performance
- Order status analysis
- Monthly sales and profit growth
- Final business insights
 
**Charts**
 
- Monthly sales trend (line chart)
- City-wise sales (bar chart)
- Category-wise sales
- Top 10 products
- Payment mode and order status distribution
 
---
 
## 🛢️ MySQL Database

The cleaned data is stored in the `sales` table of `ecommerce_project_db`. SQL queries show order status counts, city-wise net sales, top 5 products, and top 10 customers. The table is recreated on every run.

---

## 🤖 Linear Regression

The model predicts `Net_Sales` from `Quantity`, `Unit_Price`, and `Discount_Percent` for Completed orders (80% training, 20% testing).

| Metric | Result |
|---|---|
| **MAE** | 2879.09 |
| **RMSE** | 4497.41 |
| **R² Score** | 0.8312 |

> `Net_Sales` is calculated from these three columns, so this model is for learning and does not forecast future sales.

---

## ⚠️ Important Business Rule
 
For revenue and profit analysis, **Completed orders are considered separately** from Cancelled and Returned orders. Order-status analysis includes all order statuses.
 
The exact treatment of returned orders may depend on a business's refund and return policy. This project keeps the analysis simple for learning purposes.
 
---
 
## 🎓 Learning Outcomes
 
Through this project, I practiced:
 
- Data loading and cleaning with Pandas
- Grouping and summarizing data
- Working with dates and monthly trends
- Product, category, customer, and city analysis
- Calculating sales, discounts, costs, and profit
- Creating charts using Matplotlib
- Exporting analysis results to CSV reports
- Writing business insights from data
- Connecting Python with MySQL and writing SQL queries
- Training and evaluating a Linear Regression model
 
---
 
## 👨‍💻 Author
 
<div align="center">
 
**Sudhanshu Ravindra Dhande**
 
B.Tech – Artificial Intelligence
 
</div>
 
---