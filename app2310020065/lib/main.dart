import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/movie_view01.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Movie',
      // Mengatur halaman utama ke MovieView01
      home: MovieView01(),
    );
  }
}
