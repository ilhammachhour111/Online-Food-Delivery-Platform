🍔 Online Food Delivery Platform — Database Project

📌 Project Overview

This project focuses on the design and implementation of a relational database for an Online Food Delivery Platform using PostgreSQL.

The database manages customers, delivery personnel, restaurants, menus, food items, addresses, shopping carts, orders, payments, and deliveries.

The main objective is to demonstrate database design principles, entity relationships, relational constraints, data manipulation, and SQL querying techniques.

Course: CMPE343 — Database Management Systems
Academic Year: 2026/2027
Database Management System: PostgreSQL

🎯 Project Objectives

Design a relational database for an online food delivery platform.

Create an Entity-Relationship Diagram (ERD).

Implement tables using SQL Data Definition Language (DDL).

Define primary keys, foreign keys, unique constraints, and check constraints.

Insert and manage sample data using DML.

Demonstrate INSERT, SELECT, UPDATE, and DELETE operations.

Practice SQL joins, aggregate functions, subqueries, and window functions.

Maintain data integrity through referential constraints and cascading operations.

🗂️ Database Structure

The database consists of the following 18 tables:

Table

Description

person

Stores general information about people.

person_phone

Stores phone numbers associated with people.

customer

Stores customer-specific information.

delivery_boy

Stores delivery personnel information.

restaurant

Stores restaurant details.

restaurant_phone

Stores restaurant phone numbers.

restaurant_opening_hours

Stores restaurant opening hours.

menu

Stores restaurant menus.

food

Stores food items and their prices.

menu_food

Connects menus and food items (many-to-many).

address

Stores customer delivery addresses.

cart

Stores customer shopping carts.

cart_item

Stores food items added to carts.

orders

Stores customer orders.

order_item

Stores individual items belonging to orders.

payment

Stores payment transactions.

delivery

Stores delivery information.

Main Relationships

PERSON has a disjoint specialization into CUSTOMER and DELIVERY_BOY.

CUSTOMER can have multiple addresses, carts, and orders.

RESTAURANT can offer multiple menus and food items.

MENU and FOOD have a many-to-many relationship implemented through MENU_FOOD.

CART contains multiple CART_ITEM records.

ORDERS contains multiple ORDER_ITEM records.

ORDERS can have multiple PAYMENT attempts.

Each order can have at most one DELIVERY.

DELIVERY_BOY can handle multiple deliveries.

🛠️ Technologies Used

PostgreSQL — Relational database management system.

SQL — Database creation, manipulation, and querying.

pgAdmin / PostgreSQL Query Tool — SQL execution and database management.

GitHub — Project source code and documentation.

⚙️ Database Implementation

1. Data Definition Language (DDL)

DDL is used to create the database tables and define their structures and constraints.

The implementation includes:

CREATE TABLE

Primary keys (PRIMARY KEY)

Foreign keys (FOREIGN KEY)

Unique constraints (UNIQUE)

Check constraints (CHECK)

Default values (DEFAULT)

Cascading operations (ON DELETE CASCADE)

Partial unique indexes

The tables are created in an order that respects their foreign-key dependencies.

2. Data Manipulation Language (DML)

DML is used to populate and modify the database.

The project demonstrates:

INSERT Operations

Inserting records into each database table.

Adding sample customers, delivery personnel, restaurants, menus, food items, carts, orders, payments, and deliveries.

SELECT Operations

Retrieving records from individual tables.

Displaying inserted data and verifying database contents.

UPDATE Operations

Four update demonstrations are included:

Increasing the price of Baklava by 10%.

Changing a delivery boy's availability status to Busy.

Changing Order 9 from Pending to Preparing.

Updating the payment status of Order 8 to Paid.

DELETE Operations

Two deletion demonstrations are included:

Deleting a temporary customer and demonstrating cascading deletion from related tables.

Deleting an abandoned cart and demonstrating cascading deletion of its cart items.

🔎 SQL Queries and Demonstrations

The project includes 19 SQL queries demonstrating different SQL concepts.

Query

Description

SQL Concepts

Q1

Order overview

Multiple JOINs

Q2

Revenue per restaurant

SUM, COUNT, AVG, ROUND

Q3

Customers who spent more than 25

GROUP BY, HAVING

Q4

Top 5 best-selling foods

Aggregation, ORDER BY

Q5

Delivery boy performance

Date/time arithmetic

Q6

Monthly orders and revenue

TO_CHAR, GROUP BY

Q7

Customers who never placed an order

NOT EXISTS

Q8

Foods priced above their restaurant's average

Correlated subquery

Q9

Customer information formatting

String functions

Q10

Customer registration tenure

Date functions

Q11

Payment method percentage share

Window functions

Q12

Orders with multiple payment attempts

GROUP BY, STRING_AGG

Q13

Active carts and their current value

JOIN, aggregation

Q14

Restaurant ranking by revenue

RANK()

Q15

Foods that have never been ordered

NOT IN

Q16

Order size classification

CASE

Q17

Average order value per city

GROUP BY, aggregate functions

Q18

Order total integrity verification

Subquery, aggregation

Q19

Menu contents per restaurant

STRING_AGG, JOINs

🧠 Important Database Design Decisions

Disjoint ISA specialization: Each person is either a customer or a delivery boy.

Multivalued attributes: Person phone numbers, restaurant phone numbers, and opening hours are stored in separate tables.

Many-to-many relationship: MENU_FOOD implements the relationship between menus and food items.

Cart history: Customers can have multiple historical carts, but only one active cart at a time.

Historical pricing: CART_ITEM and ORDER_ITEM store unit prices to preserve the price at the time of the transaction.

Multiple payment attempts: An order can have multiple payment records.

Optional delivery: An order can have at most one delivery record.

Data integrity: Foreign keys, unique constraints, and check constraints help maintain consistent data.
