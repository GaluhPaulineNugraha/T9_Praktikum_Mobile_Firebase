// lib/main.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:praktikum_firebase/firebase_options.dart';
import 'package:praktikum_firebase/home_page.dart';
import 'package:praktikum_firebase/login_page.dart';

// Palet warna sederhana: satu warna utama (biru) + abu-abu netral
const kPrimary = Color(0xFF3B82F6);
const kTextDark = Color(0xFF1F2937);
const kTextGrey = Color(0xFF6B7280);
const kBorder = Color(0xFFD1D5DB);
const kBackground = Color(0xFFF6F7F9);
const kError = Color(0xFFDC2626);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return MaterialApp(
      title: 'Firebase Auth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimary,
          primary: kPrimary,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: kBackground,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: kTextGrey),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          border: border(kBorder),
          enabledBorder: border(kBorder),
          focusedBorder: border(kPrimary, 1.6),
          errorBorder: border(kError),
          focusedErrorBorder: border(kError, 1.6),
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

/// Menentukan halaman berdasarkan status login:
/// belum login -> LoginPage, sudah login -> HomePage.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return const HomePage();
        }

        return const LoginPage();
      },
    );
  }
}