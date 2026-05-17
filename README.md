# E-Commerce Product Data Analysis Using Web Scraping, Excel, and SQL

## Project Overview

This project is an end-to-end data collection and analysis workflow that extracts product information from an e-commerce website using Python web scraping techniques, stores the collected data in Excel, imports the data into MySQL, and performs SQL-based analysis to generate insights.

The project demonstrates practical skills in web scraping, data storage, data cleaning, and SQL analysis.

---

## Features

- Scrapes product data from Books to Scrape website
- Extracts:
  - Product Name
  - Price
  - Rating
  - Availability Status
  - Product URL
- Stores scraped data automatically in Excel
- Imports data into MySQL database
- Performs SQL analysis on collected data
- Cleans price values for numerical operations

---

## Technologies Used

- Python
- Requests
- BeautifulSoup4
- OpenPyXL
- MS Excel
- MySQL
- SQL
- VS Code

---

## Project Workflow

```text
Website
   ↓
Python Web Scraping
   ↓
Excel File (.xlsx)
   ↓
CSV Conversion
   ↓
MySQL Database
   ↓
SQL Analysis
```

---

## Project Structure

```text
E-Commerce-Product-Scraper/
│
├── product_scraper.py
├── product_data.xlsx
├── product_data.csv
├── SQL_queries.sql
├── README.md
```

---


## Required Libraries

```bash
pip install requests
pip install beautifulsoup4
pip install openpyxl
pip install mysql-connector-python
```

---

## Running the Project

Run Python script:

```bash
python product_scraper.py
```

After execution:

- Excel file is generated automatically
- Data can be imported into MySQL
- SQL queries can be used for analysis

---

## SQL Analysis Performed

### Total products scraped

```sql
SELECT COUNT(*) AS total_products
FROM products;
```

### Products by rating

```sql
SELECT rating, COUNT(*) AS total_books
FROM products
GROUP BY rating;
```

### Product availability count

```sql
SELECT availability, COUNT(*)
FROM products
GROUP BY availability;
```

### Highest priced products

```sql
SELECT product_name,
CAST(
REPLACE(REPLACE(price,'Â£',''),'£','')
AS DECIMAL(10,2)
) AS clean_price
FROM products
ORDER BY clean_price DESC;
```

### Average product price

```sql
SELECT ROUND(
AVG(
CAST(
REPLACE(REPLACE(price,'Â£',''),'£','')
AS DECIMAL(10,2)
)
),2
) AS average_price
FROM products;
```

---

## Learning Outcomes

- Understanding website HTML structure
- Extracting data using BeautifulSoup
- Sending HTTP requests using Requests
- Creating Excel files using OpenPyXL
- Data cleaning using SQL
- Working with MySQL databases
- Using aggregate functions in SQL
- Performing data analysis queries

---

## Future Improvements

- Scrape multiple pages
- Add product categories
- Store data directly into MySQL
- Create Power BI dashboard
- Perform advanced SQL analysis

---

## Author

Anjani Adabala
