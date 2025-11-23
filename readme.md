# Game Lodge Inventory Management System

## Team Information

| Name | Student ID | Role |
|------|-----------|------|
| Van Wyk Grotius | u22877194 | Backend Developer & Database, Frontend Developer, API Integration |
| Martin Smit | u22522281 | Backend Developer & Database, Frontend Developer, API Integration |


## Task Allocation

### Van Wyk Grotius
- Database design and setup
- Flask backend development
- REST API endpoints implementation
- Database integration
- JavaScript integration
- API testing

### Martin Smit
- HTML/CSS frontend design
- User interface development
- Bootstrap styling
- Page layouts
- Frontend-backend connection
- Documentation

## Project Overview

A web-based inventory management system designed for game lodges to track beverages, food products, and supplies.

## Features

- **Dashboard**: Real-time overview of inventory statistics, stock alerts, and recent transactions
- **Product Management**: Add and register new products with detailed information
- **Supplier Tracking**: Manage supplier information and product sources
- **Purchase Orders**: Record incoming stock from suppliers
- **Sales Tracking**: Monitor product sales and outgoing inventory
- **Inventory Reports**: View comprehensive reports and analytics
- **Category Management**: Organize products by type (Alcoholic Beverages, Non-Alcoholic Beverages, Fresh Produce, Meat & Protein, Dairy)

## Technologies Used

- **Backend:** Flask (Python)
- **Database:** SQLite
- **Frontend:** HTML, CSS, Bootstrap 5
- **JavaScript:** Vanilla JS for dynamic updates

## Database Schema

### Entity Relationship Diagram (ERD)
```mermaid
erDiagram
    suppliers {
        INTEGER supplier_id PK
        TEXT name
        TEXT contact_info
    }
   
    categories {
        INTEGER category_id PK
        TEXT category_name
        TEXT category_description
    }
   
    products {
        INTEGER product_id PK
        TEXT sku UK
        TEXT product_name
        INTEGER category_id FK
        INTEGER supplier_id FK
        REAL price
        INTEGER stock_quantity
        INTEGER min_stock_level
        INTEGER max_stock_level
        DATETIME created_at
        DATETIME updated_at
    }
   
    purchases_orders {
        INTEGER purchase_id PK
        INTEGER product_id FK
        INTEGER quantity
        TEXT purchase_date
    }
   
    sales_orders {
        INTEGER sales_id PK
        INTEGER product_id FK
        INTEGER quantity
        TEXT sales_date
    }
   
    stock_updates {
        INTEGER update_id PK
        INTEGER product_id FK
        INTEGER supplier_id FK
        INTEGER change_quantity
        TEXT update_date
        TEXT reason
    }

    categories ||--o{ products : "categorizes"
    suppliers ||--o{ products : "supplies"
    products ||--o{ purchases_orders : "purchased"
    products ||--o{ sales_orders : "sold"
    products ||--o{ stock_updates : "tracks"
    suppliers ||--o{ stock_updates : "supplies"
```

The database includes the following tables:

### Tables

1. **suppliers**: Supplier contact information (Bidfood SA, Makro, Meat Deli, Ultraliquor)
2. **categories**: Product categories for organizing inventory
3. **products**: Complete product information including pricing and stock levels
4. **purchases_orders**: Records of stock purchases from suppliers
5. **sales_orders**: Records of product sales
6. **stock_updates**: Complete history of all inventory changes

## Sample Data

The database includes sample data for testing:

- **4 Suppliers**: Bidfood SA, Makro, Meat Deli, Ultraliquor
- **5 Categories**:
  - Beverages - Alcoholic
  - Beverages - Non-Alcoholic
  - Food - Fresh Produce
  - Food - Meat & Protein
  - Food - Dairy
- **14 Products**: Various beverages and food items with realistic South African pricing
- **5 Purchase Orders**: Sample incoming stock transactions
- **5 Sales Orders**: Sample outgoing stock transactions
- **10 Stock Updates**: Complete transaction history

## REST API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/products` | Get all products |
| GET | `/api/products/<id>` | Get single product |
| POST | `/api/products` | Create new product |
| PUT | `/api/products/<id>` | Update product |
| DELETE | `/api/products/<id>` | Delete product |
| GET | `/api/sales` | Get all sales |
| POST | `/api/sales` | Create new sale |
| GET | `/api/stats` | Get dashboard statistics |
| GET | `/api/categories` | Get all categories |
| GET | `/api/suppliers` | Get all suppliers |

## File Structure
```
BFB 321 Project/
├── pages/              # HTML templates
│   ├── index.html
│   ├── add-product.html
│   ├── sales.html
│   ├── view-inventory.html
│   ├── login.html
│   └── register.html
├── static/             # Static files
│   └── js/
│       └── dashboard.js
├── sqlite/             # SQLite executable
├── app.py              # Flask application
├── inventory.db        # Database file
├── inventory.sql       # Database schema
└── README.md           # Readme file
```

## Installation & Setup

1. Clone the repository
```bash
git clone [YOUR_REPO_URL]
cd "BFB 321 Project"
```

2. Install dependencies
```bash
pip install flask
```

3. Initialize database
```bash
.\sqlite\sqlite3.exe inventory.db < inventory.sql
```

4. Run the application
```bash
python app.py
```

5. Open browser to: `http://127.0.0.1:5000`

## Product Categories

The system supports the following product categories:

1. **Beverages - Alcoholic**: Wines, beers, spirits, and cocktail ingredients
2. **Beverages - Non-Alcoholic**: Soft drinks, juices, water, coffee, and tea
3. **Food - Fresh Produce**: Fresh fruits, vegetables, and herbs
4. **Food - Meat & Protein**: Fresh and frozen meats, poultry, fish, and eggs
5. **Food - Dairy**: Milk, cheese, butter, yogurt, and cream

## Features

- Dashboard with real-time statistics
- Add new products to inventory
- Record sales transactions
- View complete inventory
- Track low stock alerts
- Supplier management
- Category organization

## Browser Compatibility

The application works with all modern browsers that support HTML5 and CSS3, including:
- Google Chrome 90+
- Mozilla Firefox 88+
- Microsoft Edge 90+
- Safari 14+

## Future Enhancements

- User authentication
- Advanced reporting
- Export to Excel
- Email notifications for low stock
- Barcode scanning
- Mobile app integration