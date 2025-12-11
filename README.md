# Aplikasi Belanja Sederhana

Aplikasi belanja lengkap yang dibangun dengan Flutter dan manajemen status Provider.

## Fitur

### 🏠 Layar Beranda
- Slider spanduk dengan konten promosi
- Grid kategori dengan ikon
- Bagian produk terlaris
- Produk yang direkomendasikan
- Fungsi pencarian

### 🛍️ Katalog Produk
- Toggle tampilan grid dan daftar
- Filter canggih (harga, kategori, rating, diskon)
- Opsi penyortiran (terbaru, harga, rating)
- Pencarian real-time

### 📱 Detail Produk
- Karusel gambar
- Informasi produk
- Pemilihan variasi (warna, ukuran)
- Ulasan dan rating
- Tambah ke keranjang dan wishlist

### 🛒 Keranjang Belanja
- Manajemen jumlah
- Hapus item
- Bersihkan keranjang
- Perhitungan subtotal
- Input voucher

### ❤️ Wishlist
- Simpan produk favorit
- Tambah ke keranjang dari wishlist
- Hapus dari wishlist

### 📦 Pesanan
- Riwayat pesanan
- Pelacakan status pesanan
- Detail pesanan

### 👤 Profil
- Informasi pengguna
- Edit profil
- Pengaturan
- Logout

### ⚙️ Pengaturan
- Pengaturan notifikasi
- Pilihan bahasa
- Versi aplikasi

## Stack Teknologi

- **Flutter**: Framework UI
- **Provider**: Manajemen status
- **Dart**: Bahasa pemrograman

## Dependensi

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Manajemen Status
  provider: ^6.0.5
  
  # Komponen UI
  carousel_slider: ^4.2.1
  smooth_page_indicator: ^1.1.0
  badges: ^3.1.2
  
  # Ikon
  flutter_icons: ^1.0.0
  
  # Penyimpanan Lokal
  shared_preferences: ^2.2.2
  
  # Gambar
  cached_network_image: ^3.3.0
  
  # Animasi
  lottie: ^2.7.0
  
  # Notifikasi Toast
  fluttertoast: ^8.2.2
```

## Struktur Proyek

```
lib/
├── main.dart
├── models/
│   ├── product.dart
│   ├── category.dart
│   ├── user.dart
│   ├── order.dart
│   └── cart_item.dart
├── providers/
│   ├── cart_provider.dart
│   ├── product_provider.dart
│   ├── wishlist_provider.dart
│   ├── auth_provider.dart
│   └── order_provider.dart
├── screens/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   ├── catalog/
│   ├── product_detail/
│   ├── cart/
│   ├── checkout/
│   ├── wishlist/
│   ├── orders/
│   ├── profile/
│   └── settings/
├── widgets/
│   ├── product_card.dart
│   ├── cart_item.dart
│   ├── banner_slider.dart
│   └── custom_button.dart
└── utils/
    ├── theme.dart
    ├── constants.dart
    └── dummy_data.dart
```

## Demo Login

- **Email**: `user@example.com`
- **Password**: `password123`

## Memulai

1. Klon repositori
2. Instal dependensi: `flutter pub get`
3. Jalankan aplikasi: `flutter run`