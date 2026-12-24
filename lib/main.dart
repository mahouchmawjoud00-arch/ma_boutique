
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';
import 'home_page.dart';

// Application colors
class AppColors {
  static const Color navy = Color(0xFF142B4A);
  static const Color orange = Color(0xFFFF8A24);
  static const Color softGray = Color(0xFFF2F4F7);
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkText = Color(0xFF202B3C);
}

// Application entry point
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaBoutiqueApp());
}

class MaBoutiqueApp extends StatelessWidget {
  const MaBoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ma Boutique',

      // Global application theme
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.white,

        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.orange,
          primary: AppColors.navy,
          secondary: AppColors.orange,
          surface: AppColors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navy,
          foregroundColor: AppColors.white,
          centerTitle: true,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),

      // Check whether the user is already connected
      home: const StartupPage(),
    );
  }
}

// Checks the saved login information at startup
class StartupPage extends StatelessWidget {
  const StartupPage({super.key});

  Future<Map<String, dynamic>> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();

    final bool connected = prefs.getBool('connecte') ?? false;
    final String username = prefs.getString('username') ?? '';

    return {
      'connected': connected,
      'username': username,
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _loadSession(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: AppColors.orange,
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return const LoginPage();
        }

        final data = snapshot.data!;

        if (data['connected'] == true &&
            (data['username'] as String).isNotEmpty) {
          return HomePage(username: data['username']);
        }

        return const LoginPage();
      },
    );
  }
}

