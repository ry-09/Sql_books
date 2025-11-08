
-- -- import tables 

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Books;

-- Create Book table
CREATE TABLE Books (
  Book_ID SERIAL PRIMARY KEY,
  Title VARCHAR(250),
  Author VARCHAR(250),
  Genre VARCHAR(50),
  Published_Year INT, 
  Price NUMERIC(10, 2),
  Stock INT
);



-- Create Customers table
CREATE TABLE Customers (
  Customer_ID SERIAL PRIMARY KEY,
  Name VARCHAR(250),
  Email VARCHAR(100),
  Phone VARCHAR(15),
  City VARCHAR(50), 
  Country VARCHAR(150)
);



-- Create Orders table
CREATE TABLE Orders (
  Order_ID SERIAL PRIMARY KEY,
  Customer_ID INT REFERENCES Customers(Customer_ID),
  Book_ID INT REFERENCES Book(Book_ID),
  Order_Date DATE,
  Quantity INT,
  Total_Amount NUMERIC(10, 2)
);

-- Import data into Book
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM  'R:/All Excel Practice Files/Books.csv'
DELIMITER ','
CSV HEADER;


-- Import data into Customers
COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'R:/All Excel Practice Files/Customers.csv'
DELIMITER ','
CSV HEADER;

-- Import data into Orders
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'R:/All Excel Practice Files/Orders.csv'
DElimitER ','
CSV HEADER;

select * from Orders;


-- retrieve all books in the 'fiction' genre  

SELECT 
  * 
FROM 
  Books 
WHERE lower(genre) =  'fiction';


-- book published after the year 1950 
SELECT 
  Book_ID,  
  title, 
  author,
  genre,
  Published_Year,
  price,
  stock
FROM 
  books
WHERE
  published_year > 1950;

-- list of all coustomers from the canada;
SELECT 
  Customer_ID,
   Name,
   Email,
   Phone, 
   City,
   Country
FROM 
  customers 
WHERE 
  LOWER(country) = 'canada';
   
select * from orders;
-- show the order palced in NOVEMBER 2023  

SELECT
   Order_ID,
   Customer_ID,
   Book_ID,
   Order_Date,
   Quantity,
   Total_Amount
   
FROM Orders 
WHERE Order_Date >=  '2023-11-1' and order_date <= '2023-11-30'; 


-- OR  


SELECT
   Order_ID,
   Customer_ID,
   Book_ID,
   Order_Date,
   Quantity,
   Total_Amount
   
FROM Orders 
WHERE Order_Date BETWEEN '2023-11-1' AND '2023-11-30';



--  retrieve total stock of book avaible 

SELECT
   SUM(stock) AS total_stock
FROM 
  books;

-- find the details of most expensive book:


SELECT
   MAX(price) AS total_stock
FROM 
  books;

SELECT * from books;

-- show all costomer who ordered more than 1 qunatitiy of book:
SELECT
   Order_ID,
   Customer_ID,
   Book_ID,
   Order_Date,
   Quantity,
   Total_Amount
   
FROM Orders 
WHERE quantity > 1;

-- Retrive all the order where total amount in exceeds $20 
SELECT
   Order_ID,
   Customer_ID,
   Book_ID,
   Order_Date,
   Quantity,
   Total_Amount

FROM Orders 
WHERE total_amount > 20; 

-- list all the genres avaiable in the book table; 

SELECT
  DISTINCT genre 
FROM Books;

-- find the book with the lowest stock  

SELECT 
 MIN(stock)
FROM 
  Books;

select * from books;



-- calculate the total revenue genrated from all orders:

SELECT  
  SUM(total_amount) AS Total_rev
FROM 
  Orders;


-- Retrieve the total numbers of books sold for each genre:

SELECT b.genre, SUM(o.quantity)  AS genre_sales 
FROM Books b 
JOIN  Orders o  
ON b.Book_ID = O.BOOk_ID  
GROUP BY b.genre;

-- find the average price of the book in " Fantasy " genre:
SELECT 
  genre,
  AVG(price) AS avg_g

FROM Books

WHERE  
  LOWER(genre) = 'fantasy' 

group by genre;


SELECT 
  o.quantity,
  c.name 
FROM
  Orders o
JOIN Customers c 
ON 
  c.Customer_ID = o.Customer_ID
WHERE 
  o.quantity >= 2;

-- find the most frequently  ordered book:

SELECT 
  Book_ID,
  COUNT(Order_ID) AS ORDER_COUNT 
  FROM Orders 
  GROUP BY Book_ID 
  ORDER BY ORDER_COUNT DESC LIMIT 1 ;

-----------OR----------
-- if name is also req 
SELECT 
  b.Book_ID, 
  COUNT(o.Order_ID) AS order_count,
  b.title  
FROM Orders o 
JOIN Books b 
ON o.book_id  = b.book_id 
GROUP BY b.Book_id, b.title 
ORDER BY ORDER_COUNT DESC LIMIT 1;

-- show the top 3 most expensive book in genres


SELECT
  title,
  genre,
  price
FROM Books 
WHERE lower(genre) = 'fantasy'
ORDER BY price DESC
LIMIT 3;



-- Retrive the data total quantity of books sold by each author  

SELECT 
   b.author AS Dis_a,
  SUM(o.quantity) AS Total_orders
FROM Orders o 
JOIN Books b 
ON o.Book_ID = b.Book_ID
GROUP BY Dis_a;


-- list the cities where customers who spent over $30 are located;

SELECT 
  DISTINCT c.city, 
  o.total_amount 
FROM Customers c 
JOIN Orders o 
ON
c.customer_id = o.customer_id
where o.total_amount >= 30;




-- find the customer who spend the most on orders 

SELECT 
  c.name, 
  c.customer_id,
  SUM(o.total_amount) as total_amt
FROM  Customers c
JOIN  Orders o 
ON 
  c.customer_id = o.customer_id
GROUP BY c.name, c.customer_id 
ORDER BY total_amt DESC LIMIT 1;





















































































































































































































































