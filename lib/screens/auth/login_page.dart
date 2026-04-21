import 'package:flutter/material.dart';
import '../main_navigation.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  // DEFINISI PALETTE WARNA SESUAI FOTO
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Menggunakan Beige sebagai latar belakang
      backgroundColor: colorBeige,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                const SizedBox(height: 80),

                // 2. Logo Icon dengan warna Navy & SkyBlue
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colorWhite,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colorNavy.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.local_laundry_service_rounded,
                    size: 80,
                    color: colorNavy,
                  ),
                ),

                const SizedBox(height: 30),

                // 3. Nama Aplikasi (Navy)
                const Text(
                  "QuickWash",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: colorNavy,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Solusi cuci bersih, hati pun tenang.",
                  style: TextStyle(color: colorTeal, fontSize: 14),
                ),

                const SizedBox(height: 60),

                // 4. Input Email
                _buildTextField(
                  label: "Email atau Username",
                  icon: Icons.email_outlined,
                ),

                const SizedBox(height: 20),

                // 5. Input Password
                _buildTextField(
                  label: "Password",
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),

                // Lupa Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Lupa Password?",
                      style: TextStyle(
                        color: colorTeal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 6. Tombol Login (Navy)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MainNavigation(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorNavy,
                      foregroundColor: colorWhite,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      "MASUK SEKARANG",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 7. Daftar Akun (Teal & Navy)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Belum punya akun?",
                      style: TextStyle(color: colorTeal),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Daftar Sekarang",
                        style: TextStyle(
                          color: colorNavy,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper Widget untuk TextField agar kode lebih rapi
  Widget _buildTextField({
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
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
      ),
    );
  }
}
