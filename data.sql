# TASK 13: MYSQL DATABASE

import mysql.connector
from getpass import getpass
import pandas as pd

password = getpass("Enter MySQL Password: ")

conn = mysql.connector.connect(
    host='localhost',
    user='root',
    password='password'
)
cursor = conn.cursor()


# 1. Create Database and Table

cursor.execute("CREATE DATABASE IF NOT EXISTS ecommerce_project_db")
cursor.execute("USE ecommerce_project_db")

cursor.execute("DROP TABLE IF EXISTS sales")
cursor.execute("""
CREATE TABLE sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    City VARCHAR(50),
    Product VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Unit_Cost DECIMAL(10,2),
    Discount_Percent DECIMAL(5,2),
    Payment_Mode VARCHAR(30),
    Order_Status VARCHAR(20)
)
""")


# 2. Insert Cleaned Data

sales_data = pd.read_csv('../data/cleaned_sales.csv')

columns = [
    'Order_ID', 'Order_Date', 'Customer_ID', 'City',
    'Product', 'Category', 'Quantity', 'Unit_Price',
    'Unit_Cost', 'Discount_Percent', 'Payment_Mode', 'Order_Status'
]

insert_query = "INSERT INTO sales VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)"

cursor.executemany(insert_query, sales_data[columns].values.tolist())
conn.commit()

print("Total Rows Inserted =", cursor.rowcount)


# 3. SQL Queries

def run_query(title, query):
    cursor.execute(query)
    result = pd.DataFrame(cursor.fetchall(), columns=cursor.column_names)
    print(f"\n----- {title} -----")
    print(result)

run_query("Order Status Count", """
SELECT Order_Status, COUNT(*) AS Total_Orders
FROM sales
GROUP BY Order_Status
""")

run_query("City-wise Net Sales", """
SELECT City,
       ROUND(SUM(Quantity * Unit_Price * (1 - Discount_Percent / 100)), 2) AS Net_Sales
FROM sales
WHERE Order_Status = 'Completed'
GROUP BY City
ORDER BY Net_Sales DESC
""")

run_query("Top 5 Products by Quantity", """
SELECT Product, SUM(Quantity) AS Total_Quantity
FROM sales
WHERE Order_Status = 'Completed'
GROUP BY Product
ORDER BY Total_Quantity DESC
LIMIT 5
""")

run_query("Top 10 Customers", """
SELECT Customer_ID, COUNT(*) AS Total_Orders,
       ROUND(SUM(Quantity * Unit_Price * (1 - Discount_Percent / 100)), 2) AS Net_Sales
FROM sales
WHERE Order_Status = 'Completed'
GROUP BY Customer_ID
ORDER BY Net_Sales DESC
LIMIT 10
""")

cursor.close()
conn.close()