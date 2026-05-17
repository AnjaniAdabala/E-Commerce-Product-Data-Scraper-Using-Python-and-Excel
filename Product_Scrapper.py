import requests
from bs4 import BeautifulSoup
from openpyxl import Workbook

# Website URL
url = "https://books.toscrape.com/"

# Send request to website
response = requests.get(url)

# Parse HTML content
soup = BeautifulSoup(response.text, "html.parser")

# Create Excel workbook
wb = Workbook()
ws = wb.active
ws.title = "Products"

# Add Excel headings
ws.append(["Product Name", "Price", "Rating", "Availability", "Product URL"])

# Find all product cards
products = soup.find_all("article", class_="product_pod")

# Loop through each product
for product in products:
    # Product name
    name = product.h3.a["title"]

    # Price
    price = product.find("p", class_="price_color").text

    # Rating
    rating = product.p["class"][1]

    # Availability
    availability = product.find("p", class_="instock availability").text.strip()

    # Product URL
    product_link = product.h3.a["href"]
    full_url = "https://books.toscrape.com/" + product_link

    # Save row in Excel
    ws.append([name, price, rating, availability, full_url])

# Save Excel file
wb.save("product_data.xlsx")

print("Data saved successfully in product_data.xlsx")