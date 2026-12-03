from flask import Flask, render_template, request, redirect, url_for, flash
import mysql.connector
import os
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
app.secret_key = "kuliner_basdat_rahasia"

# Database configuration from environment variables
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

# Pelanggan Section + Stored Function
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

# Menu Section ( Foreign key Relationships + LEFT JOIN )
@app.route("/menu")
def halaman_menu():
    conn = get_db()
    cur = conn.cursor(dictionary=True)

    # JOIN 4 tabel (LEFT JOIN ke level karena ID_Level boleh NULL)
    cur.execute("""
        SELECT
            m.ID_Menu,
            jm.Nama_Jenis,
            km.Nama_Kat,
            COALESCE(lv.Nama_Level, '-') AS Nama_Level,
            m.Harga
        FROM menu m
        INNER JOIN jenis_menu jm ON m.ID_Jenis = jm.ID_Jenis
        INNER JOIN kategori_menu km ON jm.ID_Kat = km.ID_Kat
        LEFT JOIN `level` lv ON m.ID_Level = lv.ID_Level
        ORDER BY m.ID_Menu ASC
    """)
    daftar_menu = cur.fetchall()

    # Data dropdown untuk form tambah menu
    cur.execute("SELECT ID_Jenis, Nama_Jenis FROM jenis_menu ORDER BY ID_Jenis")
    daftar_jenis = cur.fetchall()

    cur.execute("SELECT ID_Level, Nama_Level, Kategori_Level FROM `level` ORDER BY ID_Level")
    daftar_level = cur.fetchall()

    cur.close()
    conn.close()
    return render_template(
        "menu.html",
        daftar_menu=daftar_menu,
        daftar_jenis=daftar_jenis,
        daftar_level=daftar_level
    )


@app.route("/menu/tambah", methods=["POST"])
def tambah_menu():
    id_menu = request.form["id_menu"].strip()
    id_jenis = request.form["id_jenis"]
    # Jika dropdown level dibiarkan kosong, simpan sebagai None (NULL di MySQL)
    id_level = request.form["id_level"] or None
    harga = request.form["harga"]

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute(
            "INSERT INTO menu (ID_Menu, ID_Jenis, ID_Level, Harga) VALUES (%s, %s, %s, %s)",
            (id_menu, id_jenis, id_level, harga)
        )
        conn.commit()
        flash(f"Menu {id_menu} berhasil ditambahkan.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal menambah menu: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_menu"))


@app.route("/menu/edit/<id_menu>", methods=["POST"])
def edit_menu(id_menu):
    harga_baru = request.form["harga"]

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute(
            "UPDATE menu SET Harga = %s WHERE ID_Menu = %s",
            (harga_baru, id_menu)
        )
        conn.commit()
        flash(f"Harga menu {id_menu} berhasil diubah menjadi Rp{int(harga_baru):,}.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal mengubah harga menu: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_menu"))


@app.route("/menu/hapus/<id_menu>", methods=["POST"])
def hapus_menu(id_menu):
    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute("DELETE FROM menu WHERE ID_Menu = %s", (id_menu,))
        conn.commit()
        flash(f"Menu {id_menu} berhasil dihapus.", "success")
    except mysql.connector.Error as err:
        flash(f"Menu {id_menu} tidak bisa dihapus (masih dipakai di transaksi): {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_menu"))

# Transaction Section ( 3 Stored Procedure + COALESCE + LEFT JOIN + ON DELETE CASCADE )
@app.route("/transaksi")
def halaman_transaksi():
    conn = get_db()
    cur = conn.cursor(dictionary=True)

    # Daftar header pesanan + pembayaran
    cur.execute("""
        SELECT
            p.No_Nota,
            p.Waktu_Pesan,
            pl.Nama_Plg,
            pg.Nama_Ksr,
            ly.Nama_Lyn,
            COALESCE(p.Meja, '-') AS Meja,
            pb.Total,
            pb.Mtd_Bayar
        FROM pesanan p
        INNER JOIN pelanggan pl ON p.ID_Plg = pl.ID_Plg
        INNER JOIN pegawai pg ON p.ID_Ksr = pg.ID_Ksr
        INNER JOIN layanan ly ON p.ID_Layanan = ly.ID_Layanan
        LEFT JOIN pembayaran pb ON p.No_Nota = pb.No_Nota
        ORDER BY p.No_Nota ASC
    """)
    daftar_pesanan = cur.fetchall()

    # Daftar rincian item pesanan
    cur.execute("""
        SELECT
            dp.No_Nota,
            dp.ID_Menu,
            jm.Nama_Jenis,
            COALESCE(lv.Nama_Level, '-') AS Nama_Level,
            dp.Qty,
            dp.Harga_Satuan
        FROM detail_pesanan dp
        INNER JOIN menu m ON dp.ID_Menu = m.ID_Menu
        INNER JOIN jenis_menu jm ON m.ID_Jenis = jm.ID_Jenis
        LEFT JOIN `level` lv ON m.ID_Level = lv.ID_Level
        ORDER BY dp.No_Nota ASC, dp.ID_Menu ASC
    """)
    daftar_detail = cur.fetchall()

    # Data dropdown untuk form
    cur.execute("SELECT ID_Ksr, Nama_Ksr FROM pegawai ORDER BY ID_Ksr")
    daftar_kasir = cur.fetchall()

    cur.execute("SELECT ID_Plg, Nama_Plg FROM pelanggan ORDER BY ID_Plg")
    daftar_pelanggan = cur.fetchall()

    cur.execute("SELECT ID_Layanan, Nama_Lyn FROM layanan ORDER BY ID_Layanan")
    daftar_layanan = cur.fetchall()

    cur.execute("SELECT Meja, Kapasitas FROM meja ORDER BY Meja")
    daftar_meja = cur.fetchall()

    cur.execute("""
        SELECT
            m.ID_Menu,
            jm.Nama_Jenis,
            COALESCE(lv.Nama_Level, '-') AS Nama_Level,
            m.Harga
        FROM menu m
        INNER JOIN jenis_menu jm ON m.ID_Jenis = jm.ID_Jenis
        LEFT JOIN `level` lv ON m.ID_Level = lv.ID_Level
        ORDER BY m.ID_Menu ASC
    """)
    daftar_menu = cur.fetchall()

    cur.close()
    conn.close()
    return render_template(
        "transaksi.html",
        daftar_pesanan=daftar_pesanan,
        daftar_detail=daftar_detail,
        daftar_kasir=daftar_kasir,
        daftar_pelanggan=daftar_pelanggan,
        daftar_layanan=daftar_layanan,
        daftar_meja=daftar_meja,
        daftar_menu=daftar_menu
    )


@app.route("/transaksi/baru", methods=["POST"])
def buat_transaksi_baru():
    no_nota = request.form["no_nota"].strip()
    id_pembayaran = request.form["id_pembayaran"].strip()
    id_ksr = request.form["id_ksr"]
    id_plg = request.form["id_plg"]
    id_layanan = request.form["id_layanan"]
    meja = request.form["meja"] or None
    mtd_bayar = request.form["mtd_bayar"]
    id_menu = request.form["id_menu"]
    qty = int(request.form["qty"])

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.callproc("sp_buat_transaksi_baru", (
            no_nota, id_ksr, id_plg, id_layanan, meja,
            id_pembayaran, mtd_bayar, id_menu, qty
        ))
        conn.commit()
        flash(f"Transaksi {no_nota} berhasil dibuat. Total dihitung otomatis.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal membuat transaksi (otomatis ROLLBACK): {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_transaksi"))


@app.route("/transaksi/tambah-item", methods=["POST"])
def tambah_item_transaksi():
    no_nota = request.form["no_nota"]
    id_menu = request.form["id_menu"]
    qty = int(request.form["qty"])

    conn = get_db()
    cur = conn.cursor()
    try:
        cur.callproc("sp_tambah_item_pesanan", (no_nota, id_menu, qty))
        conn.commit()
        flash(f"Item {id_menu} (Qty: {qty}) ditambahkan ke {no_nota}. Total otomatis diperbarui.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal menambah item: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_transaksi"))


@app.route("/transaksi/hapus-item/<no_nota>/<id_menu>", methods=["POST"])
def hapus_item_transaksi(no_nota, id_menu):
    conn = get_db()
    cur = conn.cursor()
    try:
        cur.callproc("sp_hapus_item_pesanan", (no_nota, id_menu))
        conn.commit()
        flash(f"Item {id_menu} dihapus dari {no_nota}. Total otomatis dihitung ulang.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal menghapus item: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_transaksi"))


@app.route("/transaksi/hapus-nota/<no_nota>", methods=["POST"])
def hapus_nota(no_nota):
    conn = get_db()
    cur = conn.cursor()
    try:
        # Otomatis menghapus detail_pesanan & pembayaran karena ON DELETE CASCADE
        cur.execute("DELETE FROM pesanan WHERE No_Nota = %s", (no_nota,))
        conn.commit()
        flash(f"Nota {no_nota} beserta rincian dan pembayarannya berhasil dihapus.", "success")
    except mysql.connector.Error as err:
        flash(f"Gagal menghapus nota: {err}", "error")
    finally:
        cur.close()
        conn.close()

    return redirect(url_for("halaman_transaksi"))

if __name__ == "__main__":
    app.run(debug=True)