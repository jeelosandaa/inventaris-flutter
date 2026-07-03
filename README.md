# 📦 Aplikasi Manajemen Inventaris

Aplikasi mobile untuk manajemen stok barang menggunakan **Laravel** (Backend) + **Flutter** (Frontend) dengan autentikasi **JWT**.

---

## 🗂️ Struktur Proyek

```
inventaris-backend/    ← Laravel REST API
inventaris-flutter/    ← Flutter Mobile App
```

**Entitas Utama:**
- `User` (Auth) — Register, Login, Logout
- `Category` — Kategori barang (CRUD)
- `Product` — Data produk/barang (CRUD)

---

## ⚙️ Setup Backend (Laravel)

### 1. Install Laravel & Dependencies

```bash
cd inventaris-backend

# Install Laravel (buat project baru dulu)
composer create-project laravel/laravel . "^10.0"

# Salin semua file dari repo ke folder ini
# Kemudian install JWT package
composer require php-open-source-saver/jwt-auth "^2.1"
```

### 2. Konfigurasi .env

```bash
cp .env.example .env
php artisan key:generate
```

Edit `.env`:
```env
DB_DATABASE=inventaris_db
DB_USERNAME=root
DB_PASSWORD=your_password
```

### 3. Publish JWT Config & Generate Secret

```bash
php artisan vendor:publish --provider="PHPOpenSourceSaver\JWTAuth\Providers\LaravelServiceProvider"
php artisan jwt:secret
```

### 4. Konfigurasi `config/auth.php`

Pastikan guard `api` menggunakan driver `jwt`:
```php
'guards' => [
    'api' => [
        'driver'   => 'jwt',
        'provider' => 'users',
    ],
],
```

### 5. Jalankan Migrasi & Seeder

```bash
php artisan migrate
php artisan db:seed
```

### 6. Jalankan Server

```bash
php artisan serve
# Berjalan di http://localhost:8000
```

---

## 📱 Setup Frontend (Flutter)

### 1. Install Dependencies

```bash
cd inventaris-flutter
flutter pub get
```

### 2. Sesuaikan Base URL

Edit `lib/utils/api_service.dart`:

```dart
// Android Emulator
static const String baseUrl = 'http://10.0.2.2:8000/api';

// iOS Simulator
static const String baseUrl = 'http://localhost:8000/api';

// Physical Device (ganti dengan IP komputer kamu)
static const String baseUrl = 'http://192.168.x.x:8000/api';
```

### 3. Jalankan Aplikasi

```bash
flutter run
```

---

## 🔑 Endpoint API

### Auth
| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| POST | `/api/auth/register` | Daftar akun baru |
| POST | `/api/auth/login` | Masuk & dapat token |
| POST | `/api/auth/logout` | Keluar (hapus token) |
| GET | `/api/auth/me` | Data profil user |
| POST | `/api/auth/refresh` | Refresh JWT token |

### Category (butuh token)
| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/api/categories` | List semua kategori |
| POST | `/api/categories` | Buat kategori baru |
| GET | `/api/categories/{id}` | Detail kategori |
| PUT | `/api/categories/{id}` | Update kategori |
| DELETE | `/api/categories/{id}` | Hapus kategori |

### Product (butuh token)
| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/api/products` | List semua produk |
| POST | `/api/products` | Tambah produk baru |
| GET | `/api/products/{id}` | Detail produk |
| PUT | `/api/products/{id}` | Update produk |
| DELETE | `/api/products/{id}` | Hapus produk |

**Query params untuk GET /api/products:**
- `?category_id=1` — filter by kategori
- `?search=laptop` — cari by nama

---

## 🔒 Cara Pakai JWT Token

Setelah login, sisipkan token di header setiap request:

```
Authorization: Bearer <token_dari_login>
```

Di Flutter, ini ditangani otomatis oleh **Dio Interceptor** di `api_service.dart`.

---

## 🏗️ Arsitektur Flutter

```
lib/
├── main.dart                  # Entry point + BLoC providers
├── bloc/
│   ├── auth/                  # AuthBloc (login, register, logout)
│   ├── category/              # CategoryBloc (CRUD)
│   └── product/               # ProductBloc (CRUD)
├── models/
│   ├── user_model.dart
│   ├── category_model.dart
│   └── product_model.dart
├── repositories/
│   ├── auth_repository.dart   # Panggil API auth
│   ├── category_repository.dart
│   └── product_repository.dart
├── screens/
│   ├── auth/                  # Login, Register screen
│   ├── dashboard/             # Home + statistik
│   ├── category/              # List & CRUD kategori
│   └── product/               # List & CRUD produk
└── utils/
    └── api_service.dart       # Dio + JWT interceptor
```

**State Management:** `flutter_bloc` dengan pattern Event → BLoC → State

---

## 👤 Akun Demo (setelah seeder)

```
Email    : admin@inventaris.com
Password : password123
```

---

## 📋 Fitur Aplikasi

- ✅ Register & Login dengan JWT
- ✅ Auto-refresh token saat expired
- ✅ CRUD Kategori (Create, Read, Update, Delete)
- ✅ CRUD Produk dengan relasi ke Kategori
- ✅ Filter & cari produk
- ✅ Indikator stok hampir habis (< 5)
- ✅ Dashboard ringkasan inventaris
- ✅ State management dengan flutter_bloc
