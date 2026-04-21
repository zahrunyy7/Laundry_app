import 'package:flutter/material.dart';
import 'payment_page.dart';

class WeighingPage extends StatefulWidget {
  const WeighingPage({super.key});

  @override
  State<WeighingPage> createState() => _WeighingPageState();
}

class _WeighingPageState extends State<WeighingPage> {
  // PALETTE WARNA
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  bool isConnected = false;
  double weight = 0.0;
  int pricePerKg = 7000;

  void _simulateQRScan() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator(color: colorNavy)),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      setState(() {
        isConnected = true;
        weight = 5.2;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Verifikasi Timbangan Berhasil!"),
          backgroundColor: colorTeal,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    int totalPrice = (weight * pricePerKg).toInt();
    bool isWeightValid = weight >= 3.0;

    return Scaffold(
      backgroundColor: colorBeige,
      appBar: AppBar(
        title: const Text("Verifikasi Timbangan"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorWhite,
        foregroundColor: colorNavy,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Area Ilustrasi (Visual Timbangan)
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  height: 240,
                  width: 240,
                  decoration: BoxDecoration(
                    color: isConnected
                        ? colorWhite
                        : colorSkyBlue.withOpacity(0.3),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isConnected ? colorTeal : colorSkyBlue,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorNavy.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ),
                Icon(
                  isConnected
                      ? Icons.scale_rounded
                      : Icons.qr_code_scanner_rounded,
                  size: 100,
                  color: isConnected ? colorNavy : colorTeal,
                ),
              ],
            ),
            const SizedBox(height: 40),

            if (isConnected) ...[
              const Text(
                "BERAT PAKAIAN ANDA",
                style: TextStyle(
                  letterSpacing: 2,
                  color: colorTeal,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    weight.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      color: colorNavy,
                    ),
                  ),
                  const Text(
                    " Kg",
                    style: TextStyle(
                      fontSize: 24,
                      color: colorTeal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Kartu Ringkasan Harga
              if (!isWeightValid)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "⚠️ Minimal berat adalah 3.0 Kg",
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: colorNavy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "Total: Rp ${totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                    style: const TextStyle(
                      fontSize: 20,
                      color: colorWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              const SizedBox(height: 50),

              // Tombol Navigasi
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: isWeightValid
                      ? () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PaymentPage(),
                          ),
                        )
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorNavy,
                    foregroundColor: colorWhite,
                    disabledBackgroundColor: colorSkyBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "LANJUT KE PEMBAYARAN",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              TextButton(
                onPressed: () => setState(() {
                  isConnected = false;
                  weight = 0.0;
                }),
                child: const Text(
                  "Scan Ulang Timbangan",
                  style: TextStyle(
                    color: colorTeal,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ] else ...[
              const Text(
                "Letakkan pakaian di timbangan kasir,\nlalu scan kode QR untuk verifikasi berat.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: colorTeal, height: 1.5),
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 65,
                child: OutlinedButton.icon(
                  onPressed: _simulateQRScan,
                  icon: const Icon(Icons.qr_code_scanner_rounded),
                  label: const Text(
                    "SCAN QR DI KASIR",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colorNavy,
                    side: const BorderSide(color: colorNavy, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
