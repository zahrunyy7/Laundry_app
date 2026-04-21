import 'package:flutter/material.dart';
import 'profile/cart_page.dart'; // Import halaman keranjang kamu

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // MENDEFINISIKAN PALETTE WARNA SESUAI FOTO
  static const Color colorNavy = Color(0xFF2F4156);
  static const Color colorTeal = Color(0xFF567C8D);
  static const Color colorSkyBlue = Color(0xFFC8D9E6);
  static const Color colorBeige = Color(0xFFF5EFEB);
  static const Color colorWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. MENGUBAH BACKGROUND MENJADI BEIGE
      backgroundColor: colorBeige,

      // Tombol Keranjang Melayang
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CartPage()),
        ),
        label: const Text("Keranjang Saya"),
        icon: const Icon(Icons.shopping_cart),
        // 2. MENGUBAH WARNA FAB MENJADI NAVY
        backgroundColor: colorNavy,
        foregroundColor: colorWhite,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Halo, Selamat Datang!",
                        // 3. MENGUBAH WARNA TEKS KECIL MENJADI TEAL
                        style: TextStyle(fontSize: 14, color: colorTeal),
                      ),
                      Text(
                        "QuickWash Laundry",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          // 4. MENGUBAH WARNA JUDUL UTAMA MENJADI NAVY
                          color: colorNavy,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_outlined,
                      // 5. MENGUBAH WARNA IKON NOTIFIKASI MENJADI NAVY
                      color: colorNavy,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Search Bar
              SearchBar(
                leading: const Icon(
                  Icons.search,
                  // 6. MENGUBAH WARNA IKON SEARCH MENJADI TEAL
                  color: colorTeal,
                ),
                hintText: "Cari layanan laundry...",
                // 7. MENGUBAH WARNA HINT TEXT MENJADI TEAL
                hintStyle: const WidgetStatePropertyAll(
                  TextStyle(color: colorTeal),
                ),
                elevation: const WidgetStatePropertyAll(0),
                // 8. MENGUBAH BACKGROUND SEARCH BAR MENJADI SKY BLUE (LEBIH TERANG)
                backgroundColor: WidgetStatePropertyAll(
                  colorSkyBlue.withOpacity(0.5),
                ),
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 15),
                ),
              ),
              const SizedBox(height: 25),

              // SECTION 1: FULL SERVICE
              _sectionTitle("Full Service", "Cuci, Lipat, Setrika"),
              const SizedBox(height: 10),
              _buildServiceList([
                _laundryItem(context, "Cuci Lipat Rapi", "2 Jam", 8000, true),
                _laundryItem(context, "Cuci Lipat Rapi", "6 Jam", 7000, false),
                _laundryItem(
                  context,
                  "Cuci Setrika Wangi",
                  "6 Jam",
                  15000,
                  true,
                  oldPrice: 17000,
                ),
                _laundryItem(
                  context,
                  "Cuci Setrika Wangi",
                  "1 Hari",
                  10000,
                  false,
                  oldPrice: 12000,
                ),
                _laundryItem(
                  context,
                  "Setrika Wangi",
                  "1 Hari",
                  8000,
                  false,
                  oldPrice: 9000,
                ),
              ]),

              const SizedBox(height: 30),

              // SECTION 2: SELF SERVICE
              _sectionTitle("Self Service", "Maks 7kg / Mesin"),
              const SizedBox(height: 10),
              _buildServiceList([
                _laundryItem(
                  context,
                  "Cuci Saja",
                  "30 Menit",
                  10000,
                  false,
                  isPerMesin: true,
                ),
                _laundryItem(
                  context,
                  "Kering Saja",
                  "40 Menit",
                  10000,
                  false,
                  isPerMesin: true,
                ),
              ]),

              const SizedBox(height: 20),
              _buildNote("Minimal transaksi Full Service 3kg."),
              const SizedBox(height: 80), // Space agar tidak tertutup FAB
            ],
          ),
        ),
      ),
    );
  }

  // Widget Judul Section
  Widget _sectionTitle(String title, String sub) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              // 9. MENGUBAH WARNA JUDUL SECTION MENJADI NAVY
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colorNavy,
              ),
            ),
            // 10. MENGUBAH WARNA SUB-JUDUL SECTION MENJADI TEAL
            Text(sub, style: const TextStyle(fontSize: 12, color: colorTeal)),
          ],
        ),
      ],
    );
  }

  // Widget Item Laundry
  Widget _laundryItem(
    BuildContext context,
    String title,
    String duration,
    int price,
    bool isExpress, {
    int? oldPrice,
    bool isPerMesin = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        // 11. ITEM CARD TETAP PUTIH AGAR KONTRAS
        color: colorWhite,
        borderRadius: BorderRadius.circular(15),
        // 12. MENGUBAH WARNA BORDER MENJADI SKY BLUE (SANGAT TIPIS)
        border: Border.all(color: colorSkyBlue.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: colorNavy.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // 13. MENYESUAIKAN WARNA IKON: EXPRESS (TEAL), REGULER (NAVY)
          Icon(
            isPerMesin ? Icons.local_laundry_service : Icons.checkroom,
            color: isExpress ? colorTeal : colorNavy,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    // 14. MENGUBAH WARNA JUDUL ITEM MENJADI NAVY
                    color: colorNavy,
                  ),
                ),
                Text(
                  "$duration • Rp $price/${isPerMesin ? 'mesin' : 'kg'}",
                  // 15. MENGUBAH WARNA SUB-INFO ITEM MENJADI TEAL
                  style: const TextStyle(color: colorTeal, fontSize: 12),
                ),
              ],
            ),
          ),

          // TOMBOL TAMBAH KE KERANJANG
          IconButton.filled(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("$title ditambahkan ke keranjang"),
                  duration: const Duration(seconds: 1),
                  // 16. MENGUBAH WARNA SNACKBAR MENJADI TEAL
                  backgroundColor: colorTeal,
                ),
              );
            },
            icon: const Icon(Icons.add_shopping_cart, size: 20),
            // 17. MENGUBAH WARNA TOMBOL ADD MENJADI TEAL
            style: IconButton.styleFrom(
              backgroundColor: colorTeal,
              foregroundColor: colorWhite,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceList(List<Widget> items) => Column(children: items);

  Widget _buildNote(String text) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        // 18. MENGUBAH BACKGROUND NOTE MENJADI SKY BLUE (SANGAT TERANG)
        color: colorSkyBlue.withOpacity(0.3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          // 19. MENGUBAH WARNA IKON INFO MENJADI TEAL
          const Icon(Icons.info_outline, size: 16, color: colorTeal),
          const SizedBox(width: 10),
          Text(
            text,
            // 20. MENGUBAH WARNA TEKS NOTE MENJADI TEAL
            style: const TextStyle(fontSize: 11, color: colorTeal),
          ),
        ],
      ),
    );
  }
}
