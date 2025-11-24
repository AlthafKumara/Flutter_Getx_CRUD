# 🚀 Flutter GetX CRUD

**Flutter_Getx_CRUD** adalah proyek latihan CRUD menggunakan Flutter dan GetX, dibuat sebagai bagian dari internship di **Venturo Pro Indonesia**.  
Proyek ini menampilkan cara melakukan **Create, Read, Update, dan Delete** menggunakan REST API sederhana, sekaligus penggunaan state management **GetX** dalam aplikasi Flutter.

---

## 📌 **Pengenalan**

Aplikasi ini bertujuan memberikan contoh implementasi CRUD dasar pada Flutter dengan struktur yang bersih dan mudah dikembangkan.  
Meskipun belum 100% selesai, project ini sudah mencakup:

- Struktur folder yang rapi (controllers, views, services, models)
- Implementasi auth sederhana (login + register)
- Integrasi API menggunakan Dio
- Penggunaan GetX untuk state management dan navigation

---

## 🔗 **API yang Digunakan**

Proyek ini menggunakan **MockAPI.io** sebagai backend tiruan (mock API).  
Base URL yang digunakan:

https://691ebc3fbb52a1db22bee06b.mockapi.io/api/


Endpoint utama:
- **GET /users?email={email}&password={password}** — Login
- **POST /users** — Register user
- Endpoint CRUD lain mengikuti model data di MockAPI

API ini dipakai untuk keperluan latihan saja, bukan untuk produksi.

---

## 🧰 **Tools & Teknologi**

| Teknologi       | Fungsi |
|----------------|--------|
| **Flutter** | Framework UI |
| **Dart** | Bahasa pemrograman |
| **GetX** | State management, routing, dependency injection |
| **Dio** | HTTP client untuk API |
| **MockAPI** | Backend simulasi untuk latihan CRUD |
| **GitHub** | Version control repository |

---

## ▶️ **Cara Menjalankan Proyek**

1. Clone repository  
   ```bash
   git clone https://github.com/AlthafKumara/Flutter_Getx_CRUD.git
Masuk ke folder project
cd Flutter_Getx_CRUD

Install dependencies
flutter pub get


Jalankan aplikasi
flutter run

📌 Catatan Penting

Project ini belum selesai 100%.
API bersifat mock, sehingga data dapat berubah sewaktu-waktu.
Cocok sebagai referensi belajar Flutter dan GetX untuk operasi dasar CRUD.
