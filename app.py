from flask import Flask, render_template, request, redirect, url_for, flash
import sqlite3

app = Flask(__name__, template_folder='pages')
app.secret_key = 'game-lodge-secret-key-2025'

def get_db_connection():
    conn = sqlite3.connect('inventory.db')
    conn.row_factory = sqlite3.Row
    return conn

@app.route('/')
def index():
    conn = get_db_connection()
    
    total_products = conn.execute('SELECT COUNT(*) FROM products').fetchone()[0]
    low_stock = conn.execute('SELECT COUNT(*) FROM products WHERE stock_quantity <= min_stock_level').fetchone()[0]
    total_sales = conn.execute('SELECT COUNT(*) FROM sales_orders').fetchone()[0]
    total_value = conn.execute('SELECT SUM(stock_quantity * price) FROM products').fetchone()[0] or 0
    
    conn.close()
    
    return render_template('index.html',
                         total_products=total_products,
                         low_stock=low_stock,
                         total_sales=total_sales,
                         total_value=total_value,)

@app.route('/add-product', methods=['GET', 'POST'])
def add_product():
    if request.method == 'POST':
        try:
            sku = request.form['sku']
            product_name = request.form['product_name']
            category_id = request.form['category_id']
            supplier_id = request.form['supplier_id']
            price = float(request.form['price'])
            stock_quantity = int(request.form['stock_quantity'])
            min_stock_level = int(request.form['min_stock_level'])
            max_stock_level = request.form.get('max_stock_level')
            
            if max_stock_level:
                max_stock_level = int(max_stock_level)
            else:
                max_stock_level = None
            
            conn = get_db_connection()
            
            existing_sku = conn.execute('SELECT sku FROM products WHERE sku = ?', (sku,)).fetchone()
            if existing_sku:
                flash('SKU already exists. Please choose a different SKU.', 'error')
                categories = conn.execute('SELECT * FROM categories').fetchall()
                suppliers = conn.execute('SELECT * FROM suppliers').fetchall()
                conn.close()
                return render_template('add-product.html', categories=categories, suppliers=suppliers)
            
            conn.execute('''
                INSERT INTO products (sku, product_name, category_id, supplier_id, price, stock_quantity, min_stock_level, max_stock_level)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            ''', (sku, product_name, category_id, supplier_id, price, stock_quantity, min_stock_level, max_stock_level))
            
            conn.commit()
            conn.close()
            
            flash('Product added successfully!', 'success')
            return redirect(url_for('view_inventory'))
            
        except Exception as e:
            flash(f'Error adding product: {str(e)}', 'error')
            conn = get_db_connection()
            categories = conn.execute('SELECT * FROM categories').fetchall()
            suppliers = conn.execute('SELECT * FROM suppliers').fetchall()
            conn.close()
            return render_template('add-product.html', categories=categories, suppliers=suppliers)
    
    conn = get_db_connection()
    categories = conn.execute('SELECT * FROM categories ORDER BY category_name').fetchall()
    suppliers = conn.execute('SELECT * FROM suppliers ORDER BY name').fetchall()
    conn.close()
    return render_template('add-product.html', categories=categories, suppliers=suppliers)

@app.route('/sales', methods=['GET', 'POST'])
def sales():
    if request.method == 'POST':
        try:
            product_id = int(request.form['product_id'])
            quantity = int(request.form['quantity'])
            sales_date = request.form['sales_date']
            
            conn = get_db_connection()
            
            product = conn.execute('SELECT * FROM products WHERE product_id = ?', (product_id,)).fetchone()
            
            if product['stock_quantity'] < quantity:
                flash('Insufficient stock!', 'error')
                products = conn.execute('SELECT * FROM products ORDER BY product_name').fetchall()
                conn.close()
                return render_template('sales.html', products=products)
            
            conn.execute('INSERT INTO sales_orders (product_id, quantity, sales_date) VALUES (?, ?, ?)',
                        (product_id, quantity, sales_date))
            
            conn.execute('UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?',
                        (quantity, product_id))
            
            conn.execute('INSERT INTO stock_updates (product_id, supplier_id, change_quantity, update_date, reason) VALUES (?, NULL, ?, ?, ?)',
                        (product_id, -quantity, sales_date, 'sale'))
            
            conn.commit()
            conn.close()
            
            flash('Sale recorded successfully!', 'success')
            return redirect(url_for('index'))
            
        except Exception as e:
            flash(f'Error recording sale: {str(e)}', 'error')
    
    conn = get_db_connection()
    products = conn.execute('SELECT * FROM products ORDER BY product_name').fetchall()
    conn.close()
    return render_template('sales.html', products=products)

@app.route('/purchases')
def purchases():
    conn = get_db_connection()
    products = conn.execute('SELECT * FROM products ORDER BY product_name').fetchall()
    suppliers = conn.execute('SELECT * FROM suppliers ORDER BY name').fetchall()
    conn.close()
    return render_template('purchases.html', products=products, suppliers=suppliers)

@app.route('/view-inventory')
def view_inventory():
    conn = get_db_connection()
    
    total_products = conn.execute('SELECT COUNT(*) FROM products').fetchone()[0]
    total_items = conn.execute('SELECT SUM(stock_quantity) FROM products').fetchone()[0] or 0
    low_stock_count = conn.execute('SELECT COUNT(*) FROM products WHERE stock_quantity <= min_stock_level').fetchone()[0]
    total_value = conn.execute('SELECT SUM(stock_quantity * price) FROM products').fetchone()[0] or 0
    
    products = conn.execute('''
        SELECT p.*, c.category_name, s.name as supplier_name
        FROM products p
        LEFT JOIN categories c ON p.category_id = c.category_id
        LEFT JOIN suppliers s ON p.supplier_id = s.supplier_id
        ORDER BY p.product_name
    ''').fetchall()
    
    conn.close()
    
    return render_template('view-inventory.html',
                         total_products=total_products,
                         total_items=total_items,
                         low_stock_count=low_stock_count,
                         total_value=total_value,
                         products=products)

@app.route('/login')
def login():
    return render_template('login.html')

@app.route('/register')
def register():
    return render_template('register.html')

if __name__ == '__main__':
    app.run(debug=True)