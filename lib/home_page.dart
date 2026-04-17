import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  // inisialisasi data produk
  final String name;
  final String price;
  final String imageUrl;

  // konstruktor untuk menerima data produk
  const HomePage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Halaman Utama'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(imageUrl, width: 200, height: 300, fit: BoxFit.cover),
          Text('Harga: $price', style: const TextStyle(fontSize: 16)),
          Text(
            name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            child: const Text('Lihat Detail', style: TextStyle(fontSize: 14)),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}
