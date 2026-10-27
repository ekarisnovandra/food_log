# FoodLog 2.0

Aplikasi Flutter untuk mencari produk makanan melalui Open Food Facts dan mencatat konsumsi makanan secara lokal.

## Fitur

- **Beranda**: ringkasan kalori/protein hari ini dan tiga catatan terbaru.
- **Catatan**: riwayat berdasarkan tanggal, hapus makanan, dan total per hari.
- **CATAT**: tombol tengah lebih besar untuk pencarian produk atau input makanan manual.
- **Statistik**: visualisasi total kalori dalam 7 hari terakhir.
- **Pengaturan**: aktif/nonaktif filter produk yang terdaftar di Indonesia.
- Nama produk Bahasa Indonesia diprioritaskan bila `product_name_id` tersedia.
- Saat menambah produk, pilih porsi dalam gram (nilai API biasanya per 100 g).
- Penyimpanan lokal menggunakan `shared_preferences`, menggunakan kunci data versi sebelumnya `foodlog_entries_v1`.

## Cara menjalankan

1. Buka **folder utama `food_log`**, bukan subfolder `android`, di Android Studio.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter analyze`, `flutter test`, kemudian `flutter run`.
4. Saat merilis aplikasi atau menggunakan API secara nyata, gunakan alamat kontak valid:

```powershell
flutter run --dart-define=FOODLOG_CONTACT=alamat-email-valid@example.com
```

Ganti `alamat-email-valid@example.com` dengan email aktif pengelola aplikasi. Ini digunakan pada header `User-Agent` untuk memenuhi pedoman Open Food Facts.

## API dan batasan data

- Endpoint: `https://world.openfoodfacts.org/cgi/search.pl` (legacy v1, dipakai untuk pencarian **teks bebas**, karena v2 tidak mendukung keyword search).
- Filter Indonesia menambahkan `tagtype_0=countries`, `tag_contains_0=contains`, dan `tag_0=Indonesia` ke permintaan ke server.
- `lc=id` serta `Accept-Language: id` dipakai untuk konteks Indonesia dan `product_name_id` didahulukan.
- Filter **negara pemasaran produk**, bukan filter masakan tradisional. Produk tanpa data gizi mungkin muncul dengan nilai kosong.
- Pencarian dilakukan hanya ketika pengguna menekan Cari, bukan pada setiap ketikan, untuk menghormati batas API (10 permintaan pencarian per menit per IP).
- Input masakan rumahan tersedia secara manual; tidak ada nilai gizi yang dibuat-buat.
- Informasi produk bersumber dari **Open Food Facts** (ODbL). Periksa kewajiban atribusi dan share-alike bila mendistribusikan ulang data.

## Struktur proyek

```text
lib/
  main.dart                     # Aplikasi dan bottom navigation
  models/food_product.dart      # Data produk dan entri
  services/food_api_service.dart # Pencarian/filter API
  services/food_storage.dart    # Penyimpanan dan migrasi riwayat
  screens/
    home_screen.dart
    log_screen.dart
    search_screen.dart
    stats_screen.dart
    settings_screen.dart
  theme/app_theme.dart
  utils/food_helpers.dart
  widgets/common_widgets.dart
```

## Catatan instalasi Android

`android/app/build.gradle.kts` memakai Android NDK `27.0.12077973`. Bila ADB mengembalikan `INSTALL_FAILED_USER_RESTRICTED`, izinkan instalasi via USB pada opsi developer HP dan setujui dialog instalasi. Build APK berhasil **tidak berarti** APK sudah berhasil diinstal.
