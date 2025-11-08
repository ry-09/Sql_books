Overview

This project demonstrates the creation, population, and querying of a relational database for a bookstore. The database consists of three main tables: Books, Customers, and Orders. It includes SQL scripts to create tables, import data, and execute analytical queries.

Database Schema
1. Books

Stores details about the books available in the store.

Column	Data Type	Description
Book_ID	SERIAL PRIMARY KEY	Unique ID for each book
Title	VARCHAR(250)	Name of the book
Author	VARCHAR(250)	Author of the book
Genre	VARCHAR(50)	Genre of the book
Published_Year	INT	Year the book was published
Price	NUMERIC(10,2)	Price of the book
Stock	INT	Number of books available in stock
2. Customers

Stores information about customers.

Column	Data Type	Description
Customer_ID	SERIAL PRIMARY KEY	Unique ID for each customer
Name	VARCHAR(250)	Customer's full name
Email	VARCHAR(100)	Customer email address
Phone	VARCHAR(15)	Contact number
City	VARCHAR(50)	Customer's city
Country	VARCHAR(150)	Customer's country
3. Orders

Stores details of customer orders.

Column	Data Type	Description
Order_ID	SERIAL PRIMARY KEY	Unique ID for each order
Customer_ID	INT	References Customers(Customer_ID)
Book_ID	INT	References Books(Book_ID)
Order_Date	DATE	Date when the order was placed
Quantity	INT	Number of books ordered
Total_Amount	NUMERIC(10,2)	Total amount for the order