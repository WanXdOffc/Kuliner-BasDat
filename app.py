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
    # Sementara arahkan langsung ke halaman pelanggan sampai Tahap 4 selesai
    return redirect(url_for("halaman_pelanggan"))


# ==========================================
# TAHAP 1: CRUD PELANGGAN + STORED FUNCTION
# ==========================================
@app.route("/pelanggan")
def halaman_pelanggan():
    conn = get_db()
    cur = conn.cursor(dictionary=True)

    # Memanggil Stored Function fn_total_belanja_pelanggan langsung di SELECT
    cur.execute("""
        SELECT
            ID_Plg,
            Nama_Plg,
            fn_total_belanja_pelanggan(ID_Plg) AS Total_Belanja
        FROM pelanggan
        ORDER BY ID_Plg ASC
    """)
    daftar_pelanggan = cur.fetchall()

    cur.close()
    conn.close()
    return render_template("pelanggan.html", daftar_pelanggan=daftar_pelanggan)


@app.route("/pelanggan/tambah", methods=["POST"])
def tambah_pelanggan():
    id_plg = request.form["id_plg"].strip()
    nama_plg = request.form["nama_plg"].strip()

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute(
            "INSERT INTO pelanggan (ID_Plg, Nama_Plg) VALUES (%s, %s)",
            (id_plg, nama_plg)
        )
        conn.commit()
        flash(f"Pelanggan {id_plg} ({nama_plg}) berhasil ditambahkan.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal menambah pelanggan: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_pelanggan"))


@app.route("/pelanggan/edit/<id_plg>", methods=["POST"])
def edit_pelanggan(id_plg):
    nama_baru = request.form["nama_plg"].strip()

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute(
            "UPDATE pelanggan SET Nama_Plg = %s WHERE ID_Plg = %s",
            (nama_baru, id_plg)
        )
        conn.commit()
        flash(f"Data pelanggan {id_plg} berhasil diperbarui.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal mengubah pelanggan: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_pelanggan"))


@app.route("/pelanggan/hapus/<id_plg>", methods=["POST"])
def hapus_pelanggan(id_plg):
    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute("DELETE FROM pelanggan WHERE ID_Plg = %s", (id_plg,))
        conn.commit()
        flash(f"Pelanggan {id_plg} berhasil dihapus.", "success")
    except mysql.connector.Error as err:
        flash(f"Pelanggan {id_plg} tidak bisa dihapus (masih punya transaksi): {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_pelanggan"))

if __name__ == "__main__":
    app.run(debug=True)