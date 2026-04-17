// Nama  : Ivan Andransyah
// NIM   : 231240001386
//
// Contoh 1: Text Sederhana dengan MaterialApp
// Referensi: Gambar 32 di README - Running App
// Menampilkan text "Coding Flutter" menggunakan MaterialApp

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Text('Coding Flutter'),
    );
  }
}
