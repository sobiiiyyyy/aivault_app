import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

void main() {
  runApp(const AIVaultApp());
}

class AIVaultApp extends StatelessWidget {
  const AIVaultApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: 'AI Vault',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6C63FF),
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            // Make Scaffolds transparent for the MeshBackground!
            scaffoldBackgroundColor: Colors.transparent,
            textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme),
            appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
            drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFFF3F5F8)),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF8C84FF),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            // Make Scaffolds transparent for the MeshBackground!
            scaffoldBackgroundColor: Colors.transparent,
            textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
            appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
            drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFF121212)),
          ),
          themeMode: currentMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}