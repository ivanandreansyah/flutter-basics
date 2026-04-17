// Nama  : Ivan Andransyah
// NIM   : 231240001386
//
// Contoh 2: Menggunakan Scaffold dengan AppBar dan Body
// Referensi: Gambar 33-34 di README - Widget Scaffold
// Menampilkan AppBar dengan title dan body berisi text

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Coding Flutter'),
        ),
        body: const Text('Coding Flutter bersama Teknik Informatika'),
      ),
    );
  }
}
