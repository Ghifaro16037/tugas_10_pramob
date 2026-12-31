# Pengaturanku - Praktikum 10 (Pengaturan Aplikasi & Dark Mode)

Proyek Flutter lengkap untuk **Praktikum 10: Pengaturan Aplikasi dan Dark Mode**.

## Struktur Folder
- `pubspec.yaml` — Dependensi (`shared_preferences: ^2.5.6`, `provider: ^6.1.5`)
- `LAPORAN_PRAKTIKUM_10.md` — Draf laporan lengkap siap isi
- `lib/main.dart` — Entry point, tema terang/gelap, `TextScaler` global (Bonus), dan routing onboarding
- `lib/providers/settings_provider.dart` — Provider dengan `SharedPreferencesAsync`
- `lib/pages/home_page.dart` — Halaman utama dengan `colorScheme` adaptif
- `lib/pages/settings_page.dart` — Pengaturan tema, **Tugas 1** (pilihan warna tema), nama tampilan, **Bonus** (ukuran huruf & reset)
- `lib/pages/onboarding_page.dart` — **Tugas 2** (halaman sambutan pertama kali)
- `test/widget_test.dart` — Pengujian dasar tampilan HomePage

## Cara Menjalankan
1. Ekstrak folder `pengaturanku`.
2. Buka terminal di dalam folder `pengaturanku`, lalu jalankan:
   ```bash
   flutter create .
   flutter pub get
   flutter run
   ```
