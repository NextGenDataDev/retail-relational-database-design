# Retail Relational Database Design

## Project Overview

This project demonstrates the design and creation of a relational database for a fictional retail business using PostgreSQL.

The database models key retail operations, including store management, employee records, customer information, product catalogues, inventory management, sales orders, order items and payment transactions.

## Project Objectives

- Apply SQL fundamentals to relational database design.
- Create tables using appropriate PostgreSQL data types.
- Define primary and foreign key constraints.
- Establish relationships between related business entities.
- Apply `NOT NULL`, `UNIQUE`, `CHECK` and `DEFAULT` constraints.
- Implement a generated column for order item subtotals.

## Database Tables

| Table | Purpose |
|---|---|
| stores | Stores and their basic information |
| employees | Employee records and store assignments |
| customers | Customer information |
| products | Product catalogue and pricing |
| store_inventory | Product stock by store |
| orders | Customer sales orders |
| order_items | Products and quantities within orders |
| payments | Payment transactions associated with orders |

## Database Relationships

The database uses primary and foreign keys to establish relationships between its tables.

- A store can have multiple employees.
- A store can stock multiple products.
- A product can be stocked across multiple stores.
- A customer can place multiple orders.
- An order can contain multiple order items.
- An order can have multiple payment transactions.

## Technologies

- PostgreSQL
- SQL
- Git
- GitHub

## Project Scope

This is a foundational database design exercise. The focus is on table creation, relational structure, data types and constraints.

Advanced querying, data manipulation, aggregation and reporting are outside the scope of this exercise.

## Data Disclaimer

This project uses a fictional retail business scenario. It does not represent a real company's database or customer records.

## Learning Outcome

The project demonstrates foundational knowledge of relational database design and PostgreSQL table creation.