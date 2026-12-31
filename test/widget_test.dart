import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pengaturanku/pages/home_page.dart';
import 'package:pengaturanku/providers/settings_provider.dart';

void main() {
  testWidgets('HomePage renders greeting text', (WidgetTester tester) async {
    final settings = SettingsProvider();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: settings,
        child: const MaterialApp(home: HomePage()),
      ),
    );

    expect(find.text('Pengaturanku'), findsOneWidget);
    expect(find.text('Halo, Tamu!'), findsOneWidget);
  });
}
