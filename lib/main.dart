import 'package:flutter/material.dart';
import 'package:projeto_final/pages/loginpage.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Projeto Final",
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
