import 'package:flutter/material.dart';
import 'screens/auth/welcome_screen.dart';
import 'package:lubsa/theme/app_theme.dart';

void main() {
  runApp(const LubsaApp());
}

class LubsaApp extends StatelessWidget {
  const LubsaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeMode,
      builder: (context, currentMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'LÜBSA',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: const WelcomeScreen(),
        );
      },
    );
  }
}
