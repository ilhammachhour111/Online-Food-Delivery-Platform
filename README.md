## Online Food Delivery Platform

 ## Project Overview

The **Online Food Delivery Platform** is a Database Management Systems project developed using PostgreSQL. The project aims to manage the main operations of an online food delivery system, including customers, restaurants, food menus, shopping carts, orders, payments, and deliveries.

The database is designed to organize information efficiently and maintain data integrity through primary keys, foreign keys, constraints, and relationships.

## Project Objectives

- Design and implement a relational database for an online food delivery platform.
- Manage customer and delivery personnel information.
- Store restaurant details, menus, and food items.
- Manage shopping carts and cart items.
- Handle customer orders and order details.
- Record payments and delivery information.
- Use SQL queries to retrieve, analyze, and manage data.

## Technologies Used

- **PostgreSQL:** Relational database management system.
- **SQL:** Database creation, manipulation, and querying.
- **pgAdmin:** Database management and SQL execution.
- **GitHub:** Project documentation and version control.

## Database Structure

The database consists of the following tables:

- **person:** Stores general personal information.
- **person_phone:** Stores phone numbers for people.
- **customer:** Stores customer-specific information.
- **delivery_boy:** Stores delivery personnel information.
- **restaurant:** Stores restaurant details.
- **restaurant_phone:** Stores restaurant phone numbers.
- **restaurant_opening_hours:** Stores restaurant opening hours.
- **menu:** Stores restaurant menus.
- **food:** Stores available food items.
- **menu_food:** Connects menus with food items.
- **address:** Stores customer delivery addresses.
- **cart:** Stores customer shopping carts.
- **cart_item:** Stores items added to shopping carts.
- **orders:** Stores customer orders.
- **order_item:** Stores the food items included in orders.
- **payment:** Stores payment information.
- **delivery:** Stores delivery information.

## Database Implementation

### DDL – Data Definition Language

DDL statements were used to create and define the database structure, including:

- Creating tables.
- Defining primary keys and foreign keys.
- Establishing relationships between tables.
- Adding constraints to maintain data integrity.
- Creating indexes to improve data management.

### DML – Data Manipulation Language

DML statements were used to insert, update, delete, and retrieve data.

The project includes:

- **INSERT:** Populating the database tables with sample records.
- **SELECT:** Retrieving and displaying records from the tables.
- **UPDATE:** Modifying existing records.
- **DELETE:** Removing records and demonstrating cascading deletion.

## SQL Queries and Demonstrations

The project includes 19 SQL queries demonstrating different database concepts:

1. Order overview using multiple JOIN operations.
2. Revenue per restaurant using aggregate functions.
3. Customers who spent more than a specified amount.
4. Top-selling food items.
5. Delivery personnel performance.
6. Monthly orders and revenue.
7. Customers who have never placed an order.
8. Foods priced above their restaurant's average price.
9. String functions.
10. Date and time functions.
11. Payment method percentages using window functions.
12. Orders with multiple payment attempts.
13. Active shopping carts and their current value.
14. Restaurant ranking by revenue.
15. Food items that have never been ordered.
16. Order classification using CASE.
17. Average order value per city.
18. Order total integrity verification.
19. Menu contents per restaurant using STRING_AGG.

## Database Design Features

- **Primary Keys and Foreign Keys:** Ensure unique records and maintain relationships between tables.
- **One-to-Many Relationships:** Represent relationships such as customers and orders.
- **Many-to-Many Relationships:** Implemented between menus and food items through the `menu_food` table.
- **Specialization:** The `person` table is specialized into `customer` and `delivery_boy`.
- **Composite Keys:** Used in tables that represent multivalued attributes and relationships.
- **Data Integrity:** Constraints and indexes help maintain consistent and valid data.
- **Historical Pricing:** Order and cart items store their unit prices at the time of the transaction.


## Course Information

- **Course:** CMPE343 – Database Management Systems
- **Academic Year:** 2026/2027
- **Database Management System:** PostgreSQL
- **Project:** Online Food Delivery Platform

## Conclusion

This project demonstrates the practical application of relational database concepts using PostgreSQL. It covers database design, table relationships, constraints, data manipulation, and SQL querying. The implementation provides a structured database solution for managing the main operations of an online food delivery platform.ng. The implementation provides a structured database solution for managing the main operations of an online food delivery platform.
