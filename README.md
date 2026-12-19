# Sakila Database Analysis \| SQL Project

## Project Overview

This project uses the **Sakila sample database** to explore a DVD rental
business through SQL. It contains 30 SQL queries designed to retrieve,
organize, aggregate, and connect data across customers, films, rentals,
payments, staff, stores, and categories.

The goal is to demonstrate practical SQL skills and answer
business-oriented questions that could support decisions about customer
behavior, film performance, revenue, and store operations.

> **Note:** This README describes the insights that the written queries
> are designed to investigate. The SQL file contains the queries, but
> does not include their result sets; therefore, no numerical findings
> or winning categories/customers are claimed here.

## Business Questions & Analysis

### 1. Customer Analysis

-   Retrieve customer contact details for a specific customer.
-   Identify customers whose last names begin with a selected letter.
-   Calculate each customer's total payment amount.
-   Identify high-value customers based on total payments.
-   Find customers with frequent rental activity.

**Potential business insight:** These queries can help identify valuable
and highly engaged customers, supporting customer segmentation and
loyalty initiatives.

### 2. Film & Inventory Analysis

-   Find films with higher rental rates.
-   Explore film ratings and their distribution.
-   Identify films within a selected runtime range and price limit.
-   Find the longest films.
-   Count rentals for each film and rank the most-rented titles.
-   Connect films with their categories, languages, actors, and
    inventory records.

**Potential business insight:** Rental counts can highlight popular
titles, while rating, runtime, and rental-rate analysis can help
describe the catalog and support inventory or pricing decisions.

### 3. Revenue & Payment Analysis

-   Retrieve payments within a specified amount range.
-   Sort payments by value and payment date.
-   Calculate total payments per customer.
-   Rank the top five customers by total payments.
-   Calculate total payments handled by each staff member.
-   Rank staff members by payment volume.

**Potential business insight:** Payment aggregation can reveal which
customers contribute the most revenue and how payment activity is
distributed across staff members.

### 4. Category Analysis

-   Count films in each category.
-   Filter categories with more than 60 films.
-   Calculate the average rental rate for each film rating.
-   Filter ratings whose average rental rate exceeds a selected
    threshold.

**Potential business insight:** Category counts describe the size of
each catalog segment. Comparing average rental rates by rating can help
explore how pricing differs across film-rating groups.

### 5. Rental & Staff Operations

-   Count rentals handled by each staff member.
-   Identify staff members with more than 500 rentals.
-   Calculate rental frequency by customer.
-   Identify customers with at least 20 rentals.
-   Connect rental records to customers, films, and inventory.

**Potential business insight:** These queries can support operational
comparisons between staff members and help identify frequent renters.

## SQL Skills Demonstrated

-   `SELECT`, `WHERE`, `DISTINCT`
-   Filtering with `IN`, `BETWEEN`, and `LIKE`
-   Sorting with `ORDER BY` and limiting results with `LIMIT`
-   Aggregate functions: `COUNT`, `SUM`, and `AVG`
-   Grouping with `GROUP BY`
-   Group filtering with `HAVING`
-   Table relationships using `INNER JOIN`
-   Table aliases for readable queries
-   Multi-table joins across related business entities

## Project Structure

``` text
sakila-sql-analysis/
│
├── README.md
└── sakila_analysis.sql
```

## Database Tables Used

  Table             Analysis purpose
  ----------------- -------------------------------------------------
  `customer`        Customer details and segmentation
  `payment`         Payment amounts, dates, and revenue
  `film`            Film details, ratings, length, and rental rates
  `rental`          Rental activity and frequency
  `inventory`       Film inventory records
  `category`        Film category names
  `film_category`   Relationship between films and categories
  `staff`           Staff performance
  `actor`           Actor information
  `film_actor`      Relationship between films and actors
  `language`        Film language information

## How to Run

1.  Install or open a MySQL environment.
2.  Make sure the Sakila sample database is installed.
3.  Open `sakila_analysis.sql` in MySQL Workbench or another SQL client.
4.  Execute the script.
5.  Review each result set to evaluate the business questions.

The script starts by selecting the Sakila database:

``` sql
USE sakila;
```

## Notes & Possible Improvements

-   The query that calculates average rental rates by film rating uses
    the alias `avg_sales`; a clearer alias would be `avg_rental_rate`,
    because the calculation is an average rental rate rather than sales.
-   Some customer aggregations group by first and last name. For more
    reliable customer-level analysis, include `customer_id` in the
    grouping to distinguish customers who share the same name.
-   The queries calculate useful metrics, but actual business
    conclusions require executing them and reviewing the returned data.
-   Further analysis could include monthly revenue trends,
    repeat-customer rates, revenue by category, and rental trends over
    time.

## Conclusion

This project demonstrates how SQL can turn relational business data into
structured analysis. It covers customer behavior, film performance,
payment activity, category distribution, and staff operations using core
SQL querying and aggregation techniques.

**Tools:** MySQL · SQL · Sakila Sample Database
