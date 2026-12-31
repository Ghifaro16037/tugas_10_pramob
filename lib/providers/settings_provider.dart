import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  static const _keyThemeMode = 'theme_mode';
  static const _keyUserName = 'user_name';
  static const _keyColorIndex = 'color_index'; // Tugas 1
  static const _keyOnboarded = 'sudah_onboarding'; // Tugas 2
  static const _keyFontScale = 'font_scale'; // Bonus

  // Tugas 1: Daftar minimal 4 warna utama tema
  static const List<Color> seedColors = [
    Colors.indigo,
    Colors.teal,
    Colors.orange,
    Colors.pink,
  ];

  static const List<String> seedColorNames = [
    'Indigo',
    'Teal',
    'Oranye',
    'Merah Muda',
  ];

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  ThemeMode _themeMode = ThemeMode.system;
  String _userName = '';
  int _colorIndex = 0;
  bool _hasOnboarded = false;
  double _fontScale = 1.0;

  ThemeMode get themeMode => _themeMode;
  String get userName => _userName;
  int get colorIndex => _colorIndex;
  Color get seedColor => seedColors[_colorIndex.clamp(0, seedColors.length - 1)];
  bool get hasOnboarded => _hasOnboarded;
  double get fontScale => _fontScale;

  // Dipanggil sekali saat aplikasi dibuka sebelum runApp()
  Future<void> load() async {
    final savedMode = await _prefs.getString(_keyThemeMode);
    _themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == savedMode,
      orElse: () => ThemeMode.system,
    );
    _userName = await _prefs.getString(_keyUserName) ?? '';
    _colorIndex = await _prefs.getInt(_keyColorIndex) ?? 0;
    _hasOnboarded = await _prefs.getBool(_keyOnboarded) ?? false;
    _fontScale = await _prefs.getDouble(_keyFontScale) ?? 1.0;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(_keyThemeMode, mode.name);
  }

  Future<void> setUserName(String name) async {
    _userName = name.trim();
    notifyListeners();
    await _prefs.setString(_keyUserName, _userName);
  }

  // Tugas 1: Simpan indeks warna tema
  Future<void> setColorIndex(int index) async {
    _colorIndex = index.clamp(0, seedColors.length - 1);
    notifyListeners();
    await _prefs.setInt(_keyColorIndex, _colorIndex);
  }

  // Tugas 2: Selesaikan onboarding
  Future<void> completeOnboarding(String name) async {
    _userName = name.trim();
    _hasOnboarded = true;
    notifyListeners();
    await _prefs.setString(_keyUserName, _userName);
    await _prefs.setBool(_keyOnboarded, true);
  }

  // Bonus: Ubah ukuran huruf
  Future<void> setFontScale(double scale) async {
    _fontScale = scale;
    notifyListeners();
    await _prefs.setDouble(_keyFontScale, scale);
  }

  // Bonus: Reset semua pengaturan menggunakan clear()
  Future<void> resetAll() async {
    await _prefs.clear();
    _themeMode = ThemeMode.system;
    _userName = '';
    _colorIndex = 0;
    _hasOnboarded = false;
    _fontScale = 1.0;
    notifyListeners();
  }
}
