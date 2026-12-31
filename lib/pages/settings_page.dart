import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import 'onboarding_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: context.read<SettingsProvider>().userName,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Mode Tema
          Text('Tema', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.light,
                icon: Icon(Icons.light_mode),
                label: Text('Terang'),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: Icon(Icons.dark_mode),
                label: Text('Gelap'),
              ),
              ButtonSegment(
                value: ThemeMode.system,
                icon: Icon(Icons.phone_android),
                label: Text('Sistem'),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (selection) =>
                settings.setThemeMode(selection.first),
          ),

          // Tugas 1: Pilihan Warna Tema
          const SizedBox(height: 24),
          Text('Warna tema', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: List.generate(SettingsProvider.seedColors.length, (index) {
              final color = SettingsProvider.seedColors[index];
              final name = SettingsProvider.seedColorNames[index];
              final isSelected = settings.colorIndex == index;

              return ChoiceChip(
                avatar: CircleAvatar(backgroundColor: color, radius: 10),
                label: Text(name),
                selected: isSelected,
                onSelected: (_) => settings.setColorIndex(index),
              );
            }),
          ),

          // Bonus: Pengaturan Ukuran Huruf
          const SizedBox(height: 24),
          Text('Ukuran huruf', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<double>(
            segments: const [
              ButtonSegment(value: 0.85, label: Text('Kecil')),
              ButtonSegment(value: 1.0, label: Text('Sedang')),
              ButtonSegment(value: 1.2, label: Text('Besar')),
            ],
            selected: {settings.fontScale},
            onSelectionChanged: (selection) =>
                settings.setFontScale(selection.first),
          ),

          // Nama Tampilan
          const SizedBox(height: 24),
          Text('Nama tampilan', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Tulis namamu',
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              await settings.setUserName(_nameController.text);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Nama disimpan')),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('Simpan nama'),
          ),

          // Bonus: Reset Pengaturan
          const SizedBox(height: 32),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.error,
              side: BorderSide(color: colors.error),
            ),
            onPressed: () async {
              await settings.resetAll();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const OnboardingPage()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.restore),
            label: const Text('Reset pengaturan'),
          ),
        ],
      ),
    );
  }
}
