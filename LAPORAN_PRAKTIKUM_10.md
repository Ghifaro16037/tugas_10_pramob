# Laporan Praktikum 10: Pengaturan Aplikasi dan Dark Mode (Aplikasi Pengaturanku)

## 1. Judul dan Tujuan
- **Judul**: Pengaturan Aplikasi dan Dark Mode (Aplikasi Pengaturanku)
- **Tujuan**:
  1. Menyimpan dan membaca pengaturan dengan `shared_preferences`.
  2. Membuat tema terang dan gelap, lalu menggantinya saat aplikasi berjalan.
  3. Menggabungkan penyimpanan lokal dengan `Provider`.
  4. Membuat tampilan yang tetap rapi di mode gelap.

## 2. Kapan Memakai `shared_preferences`, SQLite, dan Firestore
- **`shared_preferences`**: Digunakan untuk menyimpan data pengaturan berukuran kecil berbentuk pasangan kunci–nilai (*key-value*), seperti mode tema, nama tampilan, indeks warna tema, dan status sudah onboarding.
- **SQLite**: Digunakan untuk menyimpan banyak data terstruktur di penyimpanan lokal perangkat (misalnya daftar catatan atau riwayat transaksi).
- **Firestore**: Digunakan untuk menyimpan data yang perlu dibagi atau disinkronkan antarpengguna secara daring (*online*).
- *(Catatan: Untuk data rahasia seperti token atau kata sandi, tidak boleh disimpan di `shared_preferences`, melainkan harus menggunakan penyimpanan terenkripsi).*

## 3. Alur Kode: Dari Pengguna Memilih Tema hingga Data Tersimpan
1. Pengguna memilih mode tema (Terang / Gelap / Sistem) pada `SegmentedButton` di `SettingsPage`.
2. Event `onSelectionChanged` memanggil `settings.setThemeMode(selection.first)` pada `SettingsProvider`.
3. Di dalam `SettingsProvider.setThemeMode()`:
   - Nilai `_themeMode` diperbarui di memori.
   - `notifyListeners()` dipanggil sehingga widget yang memantau (`context.watch<SettingsProvider>()`) di `MyApp` langsung melakukan *rebuild* dan tema aplikasi seketika berubah.
   - `await _prefs.setString(_keyThemeMode, mode.name)` menyimpan nama tema (`light`, `dark`, atau `system`) secara persisten menggunakan `SharedPreferencesAsync`.
4. Ketika aplikasi ditutup dan dibuka kembali, `main()` memanggil `await settings.load()` **sebelum** `runApp()` sehingga tema dan pengaturan lainnya langsung diterapkan tanpa "berkedip".

## 4. Screenshot dan Video Demo
*(Silakan tempelkan screenshot dan link video demo di bagian ini)*
- Mode terang & mode gelap
- Halaman Pengaturan (dengan pilihan warna tema dan ukuran huruf)
- Halaman Onboarding (sambutan pertama kali)
- Aplikasi praktikum sebelumnya yang sudah mendukung mode gelap (Tugas 3)

## 5. Link Repository GitHub (Public)
- `https://github.com/username/pengaturanku` *(ganti dengan link repo kamu)*

## 6. Kesimpulan
Dengan menggabungkan `SharedPreferencesAsync` dan `Provider`, perubahan pengaturan seperti mode gelap, warna tema (`colorSchemeSeed`), nama tampilan, serta ukuran huruf dapat langsung diterapkan di seluruh aplikasi dan tetap tersimpan saat aplikasi ditutup kembali. Penggunaan `Theme.of(context).colorScheme` menggantikan warna statis (`Colors.white`, `Colors.black`) memastikan tampilan tetap rapi dan terbaca baik di mode terang maupun gelap.
