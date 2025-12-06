import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Responsi 2 Mobile Paket 3",
      theme: ThemeData(
        primarySwatch: Colors.brown, // warna utama coklat
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
        ),
      ),
      home: LoginScreen(),
    );
  }
}
