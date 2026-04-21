import 'package:flutter/material.dart';
import 'instruction_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  // PALETTE WARNA
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  String? selectedMethod;

  void _processPayment() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(colorNavy),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Pembayaran Berhasil Dikonfirmasi!"),
          backgroundColor: colorTeal,
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const InstructionPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBeige,
      appBar: AppBar(
        title: const Text("Pilih Pembayaran"),
        backgroundColor: colorWhite,
        foregroundColor: colorNavy,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KARTU TOTAL TAGIHAN (NAVY STYLE)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: colorNavy,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: colorNavy.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Tagihan",
                        style: TextStyle(
                          color: colorSkyBlue.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      ),
                      const Icon(
                        Icons.receipt_long_rounded,
                        color: colorSkyBlue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Rp 50.000",
                        style: TextStyle(
                          color: colorWhite,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colorNavy,
              ),
            ),
            const SizedBox(height: 15),

            // OPSI PEMBAYARAN
            _paymentOption(
              "QRIS / E-Wallet",
              Icons.qr_code_scanner_rounded,
              "qris",
            ),
            _paymentOption(
              "Transfer Bank",
              Icons.account_balance_rounded,
              "transfer",
            ),
            _paymentOption(
              "Tunai / Cash (Di Kasir)",
              Icons.payments_rounded,
              "cash",
            ),

            const Spacer(),

            // TOMBOL BAYAR
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: selectedMethod != null ? _processPayment : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorNavy,
                  foregroundColor: colorWhite,
                  disabledBackgroundColor: colorSkyBlue,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  selectedMethod == null ? "PILIH METODE" : "BAYAR SEKARANG",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentOption(String title, IconData icon, String value) {
    bool isSelected = selectedMethod == value;
    return GestureDetector(
      onTap: () => setState(() => selectedMethod = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: colorWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? colorNavy : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            if (!isSelected)
              BoxShadow(
                color: colorNavy.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? colorNavy : colorSkyBlue.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: isSelected ? colorWhite : colorTeal),
            ),
            const SizedBox(width: 15),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: colorNavy,
              ),
            ),
            const Spacer(),
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: isSelected ? colorNavy : colorSkyBlue,
            ),
          ],
        ),
      ),
    );
  }
}
