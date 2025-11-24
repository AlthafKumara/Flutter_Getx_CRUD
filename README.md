# 📚 Flutter GetX CRUD – Library App

Aplikasi Flutter sederhana yang menampilkan implementasi **CRUD** (Create, Read, Update, Delete) menggunakan:

- GetX (State Management + Routing)
- Dio (HTTP Client)
- Hive (Local Storage)
- MockAPI (REST Backend)

Project ini dibuat sebagai latihan CRUD dengan struktur kode yang rapi dan sederhana.

---

## ✨ Fitur Utama

### 1️⃣ READ – Menampilkan Semua Buku
Menampilkan seluruh daftar buku dari MockAPI.

```md

---

### 2️⃣ READ BY USER – Menampilkan Buku Berdasarkan User Login
Mengambil buku berdasarkan `user_id` yang tersimpan di Hive.

```md

---

### 3️⃣ CREATE – Tambah Buku Baru
Fitur untuk menambah data buku baru menggunakan form.

```md

---

### 4️⃣ UPDATE – Edit Buku
Update data buku menggunakan endpoint:

```md

---

### 5️⃣ DELETE – Hapus Buku
Menghapus data buku berdasarkan ID.
```md

---

## 🗂 Struktur Folder Singkat

lib/
│── controllers/
│── models/
│── services/
│── screens/
│── routes/


---

## 🚀 Cara Menjalankan Project

### 1. Clone repository
git clone https://github.com/AlthafKumara/Flutter_Getx_CRUD


### 2. Masuk ke folder project
cd Flutter_Getx_CRUD


### 3. Install dependencies
flutter pub get


### 4. Jalankan aplikasi
flutter run


---

## 📦 Paket yang Digunakan
get: ^4.6.5
dio: ^5.4.0
hive: ^2.2.3
hive_flutter: ^1.1.0


---

## 👤 Login & Autentikasi
Aplikasi menyimpan user login menggunakan Hive:

Contoh data user dari MockAPI:
{
"name": "Althaf Kumara",
"email": "althaf@gmail.com
",
"password": "12345678",
"id": "1"
}


---

## 📝 Catatan
- Backend menggunakan MockAPI.
- Pastikan koneksi internet aktif saat menjalankan CRUD.

---

## ⭐ Author
**Althaf Kumara**  
GitHub: https://github.com/AlthafKumara
