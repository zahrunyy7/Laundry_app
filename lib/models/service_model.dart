import 'package:flutter/material.dart';

class LaundryService {
  final String category;
  final String name;
  final int price;
  final String unit;
  final String duration;
  final IconData icon; // Tambahkan ini
  final int? maxWeight;
  final int? oldPrice;

  LaundryService({
    required this.category,
    required this.name,
    required this.price,
    required this.unit,
    required this.duration,
    required this.icon, // Tambahkan ini
    this.maxWeight,
    this.oldPrice,
  });
}

List<LaundryService> laundryPrices = [
  LaundryService(
    category: "Cuci Lipat",
    name: "Ekspres 2 Jam",
    price: 8000,
    unit: "/kg",
    duration: "2 Jam",
    icon: Icons.local_laundry_service, // Kasih icon
  ),
  LaundryService(
    category: "Self Service",
    name: "Cuci Saja",
    price: 10000,
    unit: "/mesin",
    duration: "30 Menit",
    icon: Icons.wash, // Kasih icon
    maxWeight: 7,
  ),
  // ... tambahkan yang lain dengan pola yang sama
];
