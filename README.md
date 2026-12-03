# Kuliner BasDat

Kuliner BasDat is a Database Systems course project that combines a MySQL database with a Python Flask web application. It provides a small restaurant management interface for viewing sales analytics, managing customers and menu items, and recording transactions.

## Tech Stack

- Python 3 and Flask
- MySQL 8 / MySQL Connector/Python
- Jinja2 templates and HTML/CSS
- python-dotenv for environment-based database configuration
- Werkzeug and the Flask dependency packages listed in [`requirements.txt`](./requirements.txt)

## Features & Database Overview

The application routes in [`app.py`](./app.py) provide:

- `/`: sales summary, top-selling menus, cashier performance, category revenue, and dine-in/takeaway comparisons.
- `/pelanggan`: customer listing plus add, edit, and delete operations.
- `/menu`: menu listing with category and level information plus add, edit, and delete operations.
- `/transaksi`: order and payment listing, transaction creation, item addition/removal, and transaction deletion.

The database dump [`database/db_kuliner_final.sql`](./database/db_kuliner_final.sql) contains **11 tables**:

- `detail_pesanan`, `jenis_menu`, `kategori_menu`, `layanan`, `level`, `meja`, `menu`, `pegawai`, `pelanggan`, `pembayaran`, and `pesanan`

No stored function or stored procedure definitions are present in the current SQL dump. The application code references `fn_total_belanja_pelanggan` and the stored procedures `sp_buat_transaksi_baru`, `sp_tambah_item_pesanan`, and `sp_hapus_item_pesanan`, so these routines must be available in MySQL for every transaction feature to work.

## Project Structure

- [`app.py`](./app.py)
- [`requirements.txt`](./requirements.txt)
- [`.env.example`](./.env.example)
- [`README.md`](./README.md)
- [`database/`](./database/)
  - [`db_kuliner_final.sql`](./database/db_kuliner_final.sql)
- [`templates/`](./templates/)
  - [`base.html`](./templates/base.html)
  - [`index.html`](./templates/index.html)
  - [`menu.html`](./templates/menu.html)
  - [`pelanggan.html`](./templates/pelanggan.html)
  - [`transaksi.html`](./templates/transaksi.html)
- [`static/`](./static/)
  - [`style.css`](./static/style.css)
- [`reports 1 and 2/`](./reports%201%20and%202/)
  - [`LAPORAN 1 BASIS DATA.pdf`](./reports%201%20and%202/LAPORAN%201%20BASIS%20DATA.pdf)

## Setup & Installation

### Prerequisites

- Python 3.x
- MySQL 8.x
- MySQL Workbench or the MySQL command-line client
- Git

### 1. Clone the repository

```powershell
git clone https://github.com/WanXdOffc/Kuliner-BasDat
cd Kuliner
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

Create a database named `db_kuliner_final` and import [`database/db_kuliner_final.sql`](./database/db_kuliner_final.sql).

Using MySQL Workbench:

1. Open MySQL Workbench and connect to the local MySQL server.
2. Run `CREATE DATABASE db_kuliner_final;`.
3. Open `database/db_kuliner_final.sql`.
4. Select `db_kuliner_final` or run `USE db_kuliner_final;`, then execute the SQL script.

Using the MySQL CLI:

```powershell
mysql -u root -p -e "CREATE DATABASE db_kuliner_final;"
mysql -u root -p db_kuliner_final < "database/db_kuliner_final.sql"
```

### 5. Configure the environment

Copy [`.env.example`](./.env.example) to `.env`:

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

Replace `DB_USER` and `DB_PASSWORD` with your local MySQL credentials. Keep `.env` local and do not commit it.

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
