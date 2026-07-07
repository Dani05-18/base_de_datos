# EcoMarket Riwi S.A.S. — Relational Database Project

## Project description

EcoMarket Riwi S.A.S. is a fresh-food distribution company that previously
managed its entire operation in a single Excel file, shared across purchasing,
logistics, inventory, and sales teams. This led to duplicated clients,
inconsistent city/category names, and unreliable reports.

This project analyzes the raw dataset, applies normalization up to Third
Normal Form (3NF), designs an Entity-Relationship model, and implements a
relational database that stores the information consistently and supports
the business's real reporting needs.

## Technologies

- Microsoft Excel
- MySQL 8.0
- Draw.io (Entity Relationship Diagram)

## Database engine

**MySQL 8.0** — all scripts in this project were written for and tested
against a real MySQL 8.0 server, including
schema creation, data loading, the 6 business queries, insert/update/delete
operations, the two views, and the stored procedure.

Database name: `bd_daniela_zapata_esthercita` before running `ddl.sql` (the script already includes
`CREATE DATABASE` / `USE`).


## Database schema

8 tables, all prefixed with `eco_`:

- `eco_cities`
- `eco_clients`
- `eco_categories`
- `eco_distribution_centers`
- `eco_products`
- `eco_orders`
- `eco_order_details`
- `eco_inventory`


## Entity Relationship Diagram
  Draw.io (Entity Relationship Diagram)
- 

## Database creation instructions

```bash
mysql -u root -p < sql/ddl.sql
```

This creates the database `bd_daniela_zapata_esthercita` and all 8 tables with their
constraints.



## SQL query explanation

(sql/queries.sql) contains the 6 required business
queries:

1. Available inventory per product (supply planning)
2. Order history by city (commercial volume by region)
3. Total revenue by category (financial reporting)
4. Products with lowest stock (restocking alerts)
5. Clients with the most orders (most active clients)
6. Economic value of inventory per distribution center

(sql/dml.sql) contains the required DML operations:
inserting a new client with an associated order, updating a distribution
center's information, and deleting a product with no associated orders
(demonstrating that the FK constraint blocks deletion of referenced
products).



## Developer information

- Developer: Daniela Carolay Zapata Jimenez
- Clan: esthercita
- Module: Relational Databases

