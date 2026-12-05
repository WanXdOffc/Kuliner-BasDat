# Kuliner BasDat

Kuliner BasDat is a Database Systems course project built with MySQL and Python Flask. It provides a web-based interface for restaurant sales analytics, customer and menu management, and order transactions.

The project also demonstrates MySQL tables, relationships, stored functions, stored procedures, transactions, constraints, joins, aggregation, and cascade deletion.

## Tech Stack

- Python 3
- Flask 3
- MySQL 8
- mysql-connector-python
- python-dotenv
- Jinja2 and HTML/CSS
- Werkzeug

## Features & Database Overview

The routes in [`app.py`](./app.py) provide:

- `/` - sales summary, top 5 menu items, cashier performance, revenue per category, and dine-in vs takeaway analysis.
- `/pelanggan` - customer listing, addition, editing, and deletion.
- `/menu` - menu listing with category and level details, addition, price editing, and deletion.
- `/transaksi` - order and payment listings, new transaction creation, item addition/removal, and transaction deletion.

The SQL dump [`database/db_kuliner_final.sql`](./database/db_kuliner_final.sql) contains:

- **11 tables:** `detail_pesanan`, `jenis_menu`, `kategori_menu`, `layanan`, `level`, `meja`, `menu`, `pegawai`, `pelanggan`, `pembayaran`, and `pesanan`.
- **2 stored functions:**
  - `fn_hitung_total_nota` - calculates a note total from order details.
  - `fn_total_belanja_pelanggan` - calculates the total payments made by a customer.
- **3 stored procedures:**
  - `sp_buat_transaksi_baru` - creates a complete transaction with the first item and payment inside a transaction.
  - `sp_tambah_item_pesanan` - adds an item and recalculates the payment total.
  - `sp_hapus_item_pesanan` - removes an item and recalculates the payment total.

The SQL dump includes table data, primary and foreign keys, constraints, cascade deletion, and the routines listed above.

## Project Structure

- [`app.py`](./app.py) - Flask application and route handlers.
- [`requirements.txt`](./requirements.txt) - Python dependencies.
- [`.env.example`](./.env.example) - database environment variable template.
- [`README.md`](./README.md) - project setup and usage guide.
- [`database/`](./database/)
  - [`db_kuliner_final.sql`](./database/db_kuliner_final.sql) - database dump, sample data, functions, and procedures.
- [`templates/`](./templates/)
  - [`base.html`](./templates/base.html) - shared layout and navigation.
  - [`index.html`](./templates/index.html) - dashboard and sales analytics.
  - [`pelanggan.html`](./templates/pelanggan.html) - customer management.
  - [`menu.html`](./templates/menu.html) - menu management.
  - [`transaksi.html`](./templates/transaksi.html) - transaction management.
- [`static/`](./static/)
  - [`style.css`](./static/style.css) - application styles.
- [`reports 1 and 2/`](./reports%201%20and%202/)
  - [`LAPORAN 1 BASIS DATA.pdf`](./reports%201%20and%202/LAPORAN%201%20BASIS%20DATA.pdf) - course report.
  - [`LAPORAN 2 - IMPLEMENTASI DATABASE.pdf`](./reports%201%20and%202/LAPORAN%202%20-%20IMPLEMENTASI%20DATABASE.pdf) - course report.

## Setup & Installation

### Prerequisites

- Python 3.x
- MySQL 8.x
- MySQL Workbench or MySQL CLI
- Git

### 1. Clone the repository

```powershell
git clone https://github.com/WanXdOffc/Kuliner-BasDat.git
cd Kuliner-BasDat
```

### 2. Create and activate a virtual environment

Windows PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

macOS/Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install dependencies

```powershell
pip install -r requirements.txt
```

### 4. Set up the database

Create the database and import [`database/db_kuliner_final.sql`](./database/db_kuliner_final.sql). This dump creates the tables and defines the stored functions and procedures.

Using MySQL Workbench:

1. Open MySQL Workbench and connect to the MySQL server.
2. Run `CREATE DATABASE db_kuliner_final;`.
3. Open [`database/db_kuliner_final.sql`](./database/db_kuliner_final.sql).
4. Select `db_kuliner_final` or run `USE db_kuliner_final;`, then execute the full script.

Using MySQL CLI:

```powershell
mysql -u root -p -e "CREATE DATABASE db_kuliner_final;"
mysql -u root -p db_kuliner_final < "database\db_kuliner_final.sql"
```

### 5. Configure the environment

Copy [`.env.example`](./.env.example) to `.env`.

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

macOS/Linux:

```bash
cp .env.example .env
```

Exact contents of [`.env.example`](./.env.example):

```dotenv
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=pwlu
DB_NAME=db_kuliner_final
```

Fill in the local MySQL username and password. Keep `.env` private and do not commit it.

### 6. Run the application

```powershell
python app.py
```

Open `http://127.0.0.1:5000` in a browser.

## Team Members

| Name | Student ID |
|---|---|
| I Ketut Dharmawan | 2515101040 |
| Ayatullah Raditya Rassya Maulana  | 2515101015 |
| I Nyoman Yoma Mahadeva  | 2515101133 |
