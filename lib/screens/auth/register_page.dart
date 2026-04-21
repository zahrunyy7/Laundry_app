import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  // DEFINISI PALETTE WARNA
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBeige, // Latar belakang Beige
      appBar: AppBar(
        title: const Text("Buat Akun Baru"),
        backgroundColor:
            Colors.transparent, // Transparan agar menyatu dengan background
        foregroundColor: colorNavy,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daftar & Mulai Mencuci",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorNavy,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Lengkapi data dirimu untuk mendapatkan layanan terbaik kami.",
              style: TextStyle(color: colorTeal, fontSize: 14),
            ),
            const SizedBox(height: 35),

            // INPUT FIELDS
            _buildInputField(label: "Nama Lengkap", icon: Icons.person_outline),
            const SizedBox(height: 18),
            _buildInputField(label: "Email", icon: Icons.email_outlined),
            const SizedBox(height: 18),
            _buildInputField(
              label: "Nomor Telepon",
              icon: Icons.phone_android_outlined,
            ),
            const SizedBox(height: 18),
            _buildInputField(
              label: "Asal Kota",
              icon: Icons.location_city_outlined,
            ),
            const SizedBox(height: 18),
            _buildInputField(
              label: "Password",
              icon: Icons.lock_outline,
              isPassword: true,
            ),

            const SizedBox(height: 40),

            // TOMBOL DAFTAR
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  // Berhasil Daftar
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Pendaftaran Berhasil! Silakan Login."),
                      backgroundColor: colorTeal,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorNavy,
                  foregroundColor: colorWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "DAFTAR SEKARANG",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TOMBOL KEMBALI KE LOGIN
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Sudah punya akun?",
                  style: TextStyle(color: colorTeal),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Masuk Disini",
                    style: TextStyle(
                      color: colorNavy,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk Textfield
  Widget _buildInputField({
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: colorTeal, fontSize: 14),
        prefixIcon: Icon(icon, color: colorTeal),
        filled: true,
        fillColor: colorWhite,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorSkyBlue.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: colorNavy, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
      ),
    );
  }
}
