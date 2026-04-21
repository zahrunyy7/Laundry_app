import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // DEFINISI PALETTE WARNA SESUAI FOTO
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBeige, // Background utama Beige
      appBar: AppBar(
        title: const Text("Profil Pengguna"),
        backgroundColor: colorWhite,
        foregroundColor: colorNavy,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Avatar Pengguna dengan Ring Navy
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: colorNavy,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 60,
                  backgroundColor: colorSkyBlue,
                  child: Icon(Icons.person, size: 60, color: colorNavy),
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Pelanggan Setia",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: colorNavy,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Member Silver",
              style: TextStyle(color: colorTeal, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 40),

            // Kumpulan Informasi dalam Kartu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorWhite,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: colorNavy.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildProfileItem(
                      Icons.person_outline,
                      "Nama Lengkap",
                      "Andi Hermawan",
                    ),
                    const Divider(height: 30, thickness: 0.5),
                    _buildProfileItem(
                      Icons.phone_android_outlined,
                      "Nomor Telepon",
                      "0812-3456-7890",
                    ),
                    const Divider(height: 30, thickness: 0.5),
                    _buildProfileItem(
                      Icons.location_city_outlined,
                      "Asal Kota",
                      "Yogyakarta",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Tombol Logout
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Fungsi Logout
                  },
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text(
                    "LOGOUT AKUN",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(color: Colors.redAccent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Baris Informasi
  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colorSkyBlue.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: colorTeal, size: 22),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: colorTeal, fontSize: 12)),
            Text(
              value,
              style: const TextStyle(
                color: colorNavy,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
