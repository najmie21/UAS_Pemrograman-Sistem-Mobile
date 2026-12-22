
# Homely

Aplikasi mobile pencatat keuangan rumah tangga berbasis Flutter dengan arsitektur GetX, penyimpanan offline SQLite, sinkronisasi cloud Firebase (Auth & Firestore), grafik keuangan, ekspor CSV, dan notifikasi pengingat harian.

## Fitur Utama
- Login & Daftar: Email/Password dan Google Sign-In dengan sesi otomatis (*auto-login*).
- CRUD Transaksi Offline-First: Tetap berjalan saat offline (SQLite `homely.db`) dan otomatis sinkron ke Cloud Firestore saat online.
- Dashboard & Riwayat: Kartu saldo, grafik batang Pemasukan vs Pengeluaran, serta filter riwayat per bulan dan jenis transaksi.
- Laporan & Ekspor CSV: Dua *Pie Chart* per kategori setiap bulan dan ekspor laporan ke file `.csv`.
- Pengingat Harian: Notifikasi terjadwal harian sesuai jam pilihan pengguna.

## Cara Menjalankan
1. Clone repositori dan masuk ke folder project:
   `git clone https://github.com/najmie21/UAS_Pemrograman-Sistem-Mobile.git`
   `cd UAS_Pemrograman-Sistem-Mobile`
2. Unduh dependensi:
   `flutter pub get`
3. Pastikan konfigurasi Firebase (`google-services.json` & `lib/firebase_options.dart`) sudah terpasang dan metode login Email & Google aktif di Firebase Console.
4. Jalankan aplikasi:
   flutter run
5. Build APK rilis:
   `flutter build apk --release`
   Output APK: `build/app/outputs/flutter-apk/app-release.apk`
