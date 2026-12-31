import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/home_page.dart';
import 'pages/onboarding_page.dart';
import 'providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = SettingsProvider();
  await settings.load();
  runApp(
    ChangeNotifierProvider.value(
      value: settings,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp(
      title: 'Pengaturanku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: settings.seedColor,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: settings.seedColor,
        brightness: Brightness.dark,
      ),
      themeMode: settings.themeMode,
      // Bonus: Terapkan pengaturan ukuran huruf secara global
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(settings.fontScale),
          ),
          child: child!,
        );
      },
      // Tugas 2: Tampilkan onboarding hanya saat pertama kali dibuka
      home: settings.hasOnboarded ? const HomePage() : const OnboardingPage(),
    );
  }
}
