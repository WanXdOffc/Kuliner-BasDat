from flask import Flask, render_template, request, redirect, url_for, flash
import mysql.connector
import os
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
app.secret_key = "kuliner_basdat_rahasia"

# Sesuaikan dengan koneksi MySQL Workbench kamu
DB_CONFIG = {
    "host": os.getenv("DB_HOST"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "database": os.getenv("DB_NAME")
}

def get_db():
    return mysql.connector.connect(**DB_CONFIG)


@app.route("/")
def index():
    conn = get_db()
    cur = conn.cursor(dictionary=True)

    # Tes query ringan untuk cek database aktif
    cur.execute("SELECT DATABASE() AS db_aktif")
    hasil = cur.fetchone()

    cur.close()
    conn.close()

    return render_template("base.html", db_aktif=hasil["db_aktif"])
    
if __name__ == "__main__":
    app.run(debug=True)