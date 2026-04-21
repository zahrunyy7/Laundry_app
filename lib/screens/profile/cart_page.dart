import 'package:flutter/material.dart';
import '../features/weighing_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // DEFINISI PALETTE WARNA SESUAI FOTO
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    // Simulasi data dari keranjang (bisa lebih dari 1)
    final List<Map<String, String>> cartItems = [
      {"title": "Cuci Setrika Wangi", "qty": "5.0 Kg", "price": "Rp 50.000"},
      {"title": "Cuci Lipat Rapi", "qty": "2.0 Kg", "price": "Rp 16.000"},
      {
        "title": "Self Service - Cuci Saja",
        "qty": "1 Mesin",
        "price": "Rp 10.000",
      },
    ];

    return Scaffold(
      backgroundColor: colorBeige, // Background Beige
      appBar: AppBar(
        title: const Text("Keranjang Saya"),
        backgroundColor: colorWhite,
        foregroundColor: colorNavy,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Bagian Daftar Item
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return _cartItem(item["title"]!, item["qty"]!, item["price"]!);
              },
            ),
          ),

          // Bagian Ringkasan & Tombol
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: colorWhite,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: colorNavy.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Pembayaran",
                      style: TextStyle(fontSize: 16, color: colorTeal),
                    ),
                    Text(
                      "Rp 76.000",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: colorNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WeighingPage(),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorNavy, // Warna Navy
                      foregroundColor: colorWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "VERIFIKASI TIMBANGAN (SCAN QR)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ), // Padding bawah untuk layar HP kekinian
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartItem(String title, String qty, String price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: colorWhite,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: colorSkyBlue.withOpacity(0.5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorSkyBlue.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.local_laundry_service, color: colorTeal),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: colorNavy),
        ),
        subtitle: Text(qty, style: const TextStyle(color: colorTeal)),
        trailing: Text(
          price,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: colorNavy,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
