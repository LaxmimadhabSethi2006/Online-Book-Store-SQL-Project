select *
from books

select *
from orders

select *
from customers

--------------------BASIC QUERYS-------------------------

--- 1.Retrieve all books in the "Fiction" genre:
select *
from books
where genre='Fiction'


--- 2. Find books published after the year 1950:
select *
from books
where Published_Year>1950


--- 3. List all customers from the Canada:
select *
from customers
where Country='Canada'

--- 4. Show orders placed in November 2023:
select *
from orders
where Order_Date between '2023-11-01' and '2023-11-30'


--- 5. Retrieve the total stock of books available:
select 
sum(stock) as total_stock
from books

--- 6. Find the details of the most expensive book:
select top 1*
from books
order by price desc

select *
from books
order by price desc


--- 7. Show all customers who ordered more than 1 quantity of a book:
select *
from orders
where Quantity>1


--- 8. Retrieve all orders where the total amount exceeds $20:
select *
from orders
where Total_Amount>20



--- 9. List all genres available in the Books table:
select distinct Genre
from books


--- 10. Find the book with the lowest stock:
select *
from books
order by Stock asc

select top 1*
from books
order by Stock asc


--- 11. Calculate the total revenue generated from all orders:
select 
sum(Total_Amount) as total_revenue
from orders


--------------------------ADVANCE QUERY---------------------------


---1. Retrieve the total number of books sold for each genre:

select 
b.genre,sum(o.quantity) as total_books_sold 
from books b
join orders o
on o.Book_ID=b.Book_ID
group by b.genre



---2. Find the average price of books in the "Fantasy" genre:
select 
avg(price) as average_price
from books
where Genre='Fantasy'

---3. List customers who have placed at least 2 orders:
select 
Customer_ID,
count(order_id) as total_order
from orders
group by Customer_ID
having count(order_id)>=2

---4. Find the most frequently ordered book:
select
book_id,
count(order_id) as total_order
from orders
group by book_id
order by total_order desc


---5. Show the top 3 most expensive books of 'Fantasy' Genre:
select top 3 *
from books
where Genre='Fantasy'
order by price desc


---6. Retrieve the total quantity of books sold by each author:
select
b.author,
sum(o.quantity) as total_quantity
from books b
join orders o
on b.book_id=o.book_id
group by b.author


---7. List the cities where customers who spent over $30 are located:
select distinct c.city,o.Total_Amount
from customers c
join orders o
on c.Customer_ID=o.Customer_ID
where Total_Amount>30



---8. Find the customer who spent the most on orders:


select top 1
c.customer_id,
c.name,
sum(o.total_amount) as total_spent
from Customers c
join Orders o
on c.Customer_ID=o.Customer_ID
group by c.customer_id,c.name
order by total_spent desc


---9. Calculate the stock remaining after fulfilling all orders:

select 
b.book_id,
b.title,
b.stock,
coalesce(sum(o.Quantity),0) as order_quantity,
b.stock-coalesce(sum(o.Quantity),0) as remaining_quantity
from books b
left join orders o
on b.book_id=o.book_id
group by b.book_id,b.title,b.stock