import 'package:flutter/material.dart';
import 'paginas/login_pagina.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Responsivo',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const LoginPagina(),
    );
  }
}
