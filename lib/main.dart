import 'package:flutter/material.dart';
import 'screens/auth/login_page.dart';

// PERBAIKAN: Nama di runApp harus sama dengan nama class di bawahnya
void main() => runApp(const LaundrySelfServiceApp());

class LaundrySelfServiceApp extends StatelessWidget {
  const LaundrySelfServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blueAccent),
      // Pastikan class LoginPage sudah ada di file login_page.dart
      home: const LoginPage(),
    );
  }
}
