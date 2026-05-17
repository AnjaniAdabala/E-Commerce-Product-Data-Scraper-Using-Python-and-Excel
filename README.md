# E-Commerce-Product-Data-Scraper-Using-Python-and-Excel

## Project Overview
This project is a Python-based web scraping application that extracts product information from the website **Books to Scrape** and automatically saves the collected data into an Excel file.

The project demonstrates web scraping, data extraction, and Excel automation using Python.

## Features
- Scrapes product details from a website
- Extracts:
  - Product Name
  - Price
  - Rating
  - Availability Status
  - Product URL
- Automatically creates and saves an Excel file
- Stores structured data for future analysis

## Technologies Used
- Python
- Requests
- BeautifulSoup4
- OpenPyXL
- MS Excel

## Project Structure

```text
E-Commerce-Product-Scraper/
│
├── product_scraper.py
├── product_data.xlsx
├── README.md
└── requirements.txt
```

## Installation

Clone the repository:

```bash
git clone https://github.com/your-username/E-Commerce-Product-Scraper.git
```

Move into the project folder:

```bash
cd E-Commerce-Product-Scraper
```

Install required libraries:

```bash
pip install -r requirements.txt
```

## Required Libraries

```bash
pip install requests
pip install beautifulsoup4
pip install openpyxl
```

## Run the Project

Run the Python file:

```bash
python product_scraper.py
```

## Output

After execution, an Excel file named:

```text
product_data.xlsx
```

will be created automatically containing product information.

## Learning Outcomes
- Understanding HTML structure
- Working with BeautifulSoup
- Sending HTTP requests using Requests
- Extracting data from websites
- Creating Excel files using OpenPyXL
- Automating data collection tasks

## Future Improvements
- Scrape multiple pages
- Add product categories
- Add data filtering
- Export data into CSV format
- Perform basic data analysis

## Author

Anjani Adabala
