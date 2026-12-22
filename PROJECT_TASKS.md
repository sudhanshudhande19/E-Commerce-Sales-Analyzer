# Project Tasks – E-Commerce Sales Data Analyzer

This file contains the complete task list for the E-Commerce Sales Data Analyzer project.

## Task 1 – Data Loading and Understanding

- Import the required Python libraries.
- Load the sales dataset using Pandas.
- Display the first and last rows.
- Check the number of rows and columns.
- Display column names and data types.
- Check missing values and duplicate records.
- Generate basic statistical information.

## Task 2 – Data Cleaning

- Check and handle missing values.
- Remove duplicate records.
- Convert `Order_Date` into datetime format.
- Check numeric columns and invalid values.
- Create `Gross_Sales`.
- Create `Discount_Amount`.
- Create `Net_Sales`.
- Save the cleaned dataset as `data/cleaned_sales.csv`.

## Task 3 – Basic Sales Statistics

- Calculate total orders and unique customers.
- Calculate total products and quantity sold.
- Count Completed, Cancelled, and Returned orders.
- Calculate Gross Sales, Discount Amount, and Net Sales.
- Find average, highest, and lowest unit prices.

## Task 4 – Product-wise Sales Analysis

- Calculate product-wise order counts and quantities.
- Calculate Gross Sales, Discount Amount, and Net Sales for each product.
- Find the top 5 best-selling products.
- Compare product performance.

## Task 5 – Category-wise Sales Analysis

- Calculate category-wise orders and quantities.
- Calculate category-wise Gross Sales, Discount Amount, and Net Sales.
- Find the highest and lowest selling categories.
- Calculate each category's share of total sales.

## Task 6 – Monthly Sales Analysis

- Extract month and year from `Order_Date`.
- Calculate monthly orders and quantities.
- Calculate monthly Gross Sales, Discount Amount, and Net Sales.
- Find the highest and lowest sales months.
- Calculate month-over-month sales growth.

## Task 7 – Customer Analysis

- Count unique customers.
- Calculate customer-wise orders and quantities.
- Calculate customer-wise sales and average order value.
- Find the top 10 customers by orders and sales.
- Identify repeat and one-time customers.
- Analyze customer payment modes.

## Task 8 – City-wise Sales Analysis

- Calculate city-wise orders and customers.
- Calculate city-wise quantities and unique products.
- Calculate Gross Sales, Discount Amount, and Net Sales by city.
- Analyze city-wise order statuses and payment modes.
- Find the highest and lowest sales cities.
- Compare city performance.

## Task 9 – Sales Data Visualization

- Create a monthly sales trend line chart.
- Create a city-wise sales bar chart.
- Create a category-wise sales chart.
- Create a top 10 products chart.
- Create payment mode and order status charts.
- Save charts inside the `charts/` folder.

## Task 10 – Profit and Discount Analysis

- Calculate Total Cost.
- Calculate Profit and Profit Percentage.
- Complete overall profit analysis.
- Complete product-wise profit analysis.
- Complete category-wise profit analysis.
- Analyze discounts and their effect on profit.
- Complete city-wise profit analysis.
- Save profit reports inside the `reports/` folder.

## Task 11 – Advanced Sales Insights and Final Reports

- Prepare an overall business performance report.
- Find top products, customers, cities, and categories.
- Analyze Completed, Cancelled, and Returned orders.
- Analyze repeat and one-time customers.
- Calculate monthly sales and profit growth.
- Write five business recommendations.
- Export final business insight reports as CSV files.

## Task 12 – Project Documentation and GitHub

- Complete the `README.md` file.
- Complete this `PROJECT_TASKS.md` file.
- Check and update `requirements.txt`.
- Organize the project folders and files.
- Test the Python project from start to finish.
- Add a suitable `LICENSE` file.
- Upload the project to GitHub.
- Write a clear repository description.
- Add screenshots or sample charts to the repository if useful.

## Task 13 – MySQL Database

- Connect Python with MySQL.
- Create the `ecommerce_project_db` database and `sales` table.
- Insert the cleaned data into the table.
- Run SQL queries for order status, city-wise sales, top 5 products, and top 10 customers.

## Task 14 – Linear Regression

- Use `Quantity`, `Unit_Price`, and `Discount_Percent` as features and `Net_Sales` as the target.
- Use Completed orders and split the data into training and testing sets.
- Train a Linear Regression model.
- Evaluate it using MAE, RMSE, and R² score.
- Create an actual vs predicted chart and predict a new order.

---

## Project Completion Checklist

- [ ] Task 1 – Data Loading and Understanding
- [ ] Task 2 – Data Cleaning
- [ ] Task 3 – Basic Sales Statistics
- [ ] Task 4 – Product-wise Sales Analysis
- [ ] Task 5 – Category-wise Sales Analysis
- [ ] Task 6 – Monthly Sales Analysis
- [ ] Task 7 – Customer Analysis
- [ ] Task 8 – City-wise Sales Analysis
- [ ] Task 9 – Sales Data Visualization
- [ ] Task 10 – Profit and Discount Analysis
- [ ] Task 11 – Advanced Sales Insights and Final Reports
- [ ] Task 12 – Project Documentation and GitHub
- [ ] Task 13 – MySQL Database
- [ ] Task 14 – Linear Regression

## Notes

- The dataset is a sample dataset created for learning and practice.
- Keep the original dataset unchanged and save cleaned data separately.
- For revenue and profit reporting, analyze Completed orders separately from Cancelled and Returned orders.
- Save generated charts in `charts/` and CSV reports in `reports/`.