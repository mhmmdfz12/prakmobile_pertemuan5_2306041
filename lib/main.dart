import 'package:flutter/material.dart';
import 'home_page.dart';
import 'second_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // data produk
  final String name = "Iphone 17 Pro Max";
  final String price = "Rp 100.000";
  final String imageUrl =
      "https://cdn.antaranews.com/cache/1200x800/2025/07/18/InShot_20250718_135021195.jpg";
  final String description = "256GB, RAM 16GB, Kamera 108MP, Baterai 5000mAh";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) =>
            HomePage(name: name, price: price, imageUrl: imageUrl),
        '/second': (context) => SecondPage(
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
        ),
      },
    );
  }
}
