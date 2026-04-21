class LaundryCalculator {
  // Fungsi menghitung total harga berdasarkan berat dan harga layanan per kilo
  static int calculateTotal(double weight, int pricePerKg) {
    double total = weight * pricePerKg;
    return total.toInt();
  }

  // Fungsi memformat mata uang Rupiah sederhana
  static String formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }
}
