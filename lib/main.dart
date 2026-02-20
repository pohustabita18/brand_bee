import 'package:flutter/material.dart';
import 'common/app_colors.dart';
import 'screens/auth/registration_screen.dart';

void main() {
  // Punctul de start al aplicației Flutter
  runApp(const BrandVibeApp());
}

class BrandVibeApp extends StatelessWidget {
  const BrandVibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BrandVibe Marketplace',

      // Configurarea temei globale pentru a respecta estetica pastelată
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.accentPeach,
        scaffoldBackgroundColor: AppColors.peachBackground,

        // Configurarea fontului și a textului pentru un aspect "premium"
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: AppColors.textBlack),
        ),

        // Stilul butoanelor și al elementelor de interfață
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accentPeach ?? Colors.pink,
          background: AppColors.peachBackground,
        ),
      ),

      // Ecranul inițial unde utilizatorul alege dacă este Brand sau Creator
      home: const RegistrationScreen(),
    );
  }
}
