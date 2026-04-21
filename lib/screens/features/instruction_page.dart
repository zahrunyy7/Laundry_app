import 'package:flutter/material.dart';

class InstructionPage extends StatelessWidget {
  const InstructionPage({super.key});

  // DEFINISI PALETTE WARNA
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBeige, // Background Beige yang kalem
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Header Sukses dengan aksen Teal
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
                  Icons.auto_awesome_rounded,
                  size: 80,
                  color: colorTeal,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "SIAP DIGUNAKAN!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: colorNavy,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Pembayaran Anda telah kami terima.",
                style: TextStyle(color: colorTeal, fontSize: 14),
              ),

              const SizedBox(height: 40),

              // Nomor Mesin yang Aktif (Navy Card)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: colorWhite,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: colorSkyBlue.withOpacity(0.5)),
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
                    const Text(
                      "NOMOR MESIN ANDA",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: colorTeal,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "05",
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: colorNavy,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Kartu Instruksi
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Petunjuk Penggunaan:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: colorNavy,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildStep(
                Icons.local_laundry_service_outlined,
                "Masukkan pakaian ke dalam mesin nomor 05.",
              ),
              _buildStep(
                Icons.qr_code_scanner_rounded,
                "Scan QR di mesin untuk deterjen & softener.",
              ),
              _buildStep(
                Icons.play_circle_outline_rounded,
                "Tutup pintu rapat dan tekan tombol START.",
              ),

              const SizedBox(height: 50),

              // Tombol Kembali ke Beranda (Navy)
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text(
                    "KEMBALI KE BERANDA",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorNavy,
                    foregroundColor: colorWhite,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget bantuan untuk list instruksi dengan palette Teal/Navy
  Widget _buildStep(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: colorSkyBlue.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: colorTeal),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: colorNavy,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
