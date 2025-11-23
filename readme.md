# Game Lodge Inventory Management System

A web-based inventory management system designed specifically for game lodges to track beverages, food products, and supplies. Built with HTML, Bootstrap, and SQLite.

## Features

- **Dashboard**: Real-time overview of inventory statistics, stock alerts, and recent transactions
- **Product Management**: Add and register new products with detailed information
- **Supplier Tracking**: Manage supplier information and product sources
- **Purchase Orders**: Record incoming stock from suppliers
- **Sales Tracking**: Monitor product sales and outgoing inventory
- **Inventory Reports**: View comprehensive reports and analytics
- **Category Management**: Organize products by type (Alcoholic Beverages, Non-Alcoholic Beverages, Fresh Produce, Meat & Protein, Dairy)

## Database Setup

### Using SQLite Command Line

1. Open command prompt/terminal in the project directory
2. Navigate to your project folder:
```bash
   cd "C:\Users\User\Documents\BFB 321\BFB 321 Project"
```
3. Create the database:
```bash
   .\sqlite\sqlite3.exe inventory.db < inventory.sql
```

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

## File Structure
```
BFB 321 Project/
├── pages/
│   ├── index.html              # Main dashboard
│   ├── add-product.html        # Add new products
│   ├── purchases.html          # Record purchases
│   ├── sales.html              # Record sales
│   ├── view-inventory.html     # View all inventory
│   ├── login.html              # User login
│   └── register.html           # User registration
├── sqlite/
│   └── sqlite3.exe             # SQLite executable
├── inventory.sql               # Database schema and sample data
├── inventory.db                # SQLite database (created after running setup)
└── README.md                   # This file
```

## Usage

1. Initialize the database using the SQLite command line method above
2. Open `pages/index.html` in your web browser
3. Navigate through the different pages:
   - **Dashboard**: View inventory statistics and recent transactions
   - **Add Product**: Register new products to inventory
   - **Purchases**: Record stock purchased from suppliers
   - **Sales**: Record product sales
   - **View Inventory**: Browse complete inventory list

## Technologies Used

- **HTML5**: Structure and semantic markup
- **Bootstrap 5.3.8**: Responsive UI framework and styling
- **Bootstrap Icons**: Icon library for visual elements
- **SQLite**: Lightweight database for data persistence
- **South African Rand (R)**: Currency for pricing

## Product Categories

The system supports the following product categories:

1. **Beverages - Alcoholic**: Wines, beers, spirits, and cocktail ingredients
2. **Beverages - Non-Alcoholic**: Soft drinks, juices, water, coffee, and tea
3. **Food - Fresh Produce**: Fresh fruits, vegetables, and herbs
4. **Food - Meat & Protein**: Fresh and frozen meats, poultry, fish, and eggs
5. **Food - Dairy**: Milk, cheese, butter, yogurt, and cream

## Key Features

### Dashboard
- Display total products, stock alerts, total sales, and inventory value
- Show recent inventory transactions
- Quick action buttons for common tasks

### Product Management
- Unique SKU codes for each product
- Categorization by product type
- Supplier assignment
- Pricing in South African Rand
- Stock quantity tracking
- Minimum and maximum stock level alerts

### Stock Control
- Purchase order tracking
- Sales order recording
- Real-time stock level updates
- Historical transaction records

## Browser Compatibility

The application works with all modern browsers that support HTML5 and CSS3, including:
- Google Chrome 90+
- Mozilla Firefox 88+
- Microsoft Edge 90+
- Safari 14+

## Project Information

- **Course**: BFB 321
- **Year**: 2025
- **Focus**: Game Lodge Inventory Management
- **Region**: South Africa

## Future Enhancements

This is currently a frontend prototype. Future development may include:
- Backend integration with Python Flask
- Database connectivity for real-time updates
- User authentication and authorization
- Advanced reporting and analytics
- Mobile responsive improvements
- Barcode scanning functionality
<<<<<<< HEAD
- Multi-location inventory tracking
=======
- Multi-location inventory tracking

## Notes

Note: This is currently a static HTML application. For production use, backend functionality will need to be added for database connectivity and form processing.

## License

Student Project - All rights reserved © 2025 Game Lodge Inventory System

---

For questions or support, please contact the development team.
>>>>>>> 19a6d13403e4981b9d918520d7ce29c109482687
