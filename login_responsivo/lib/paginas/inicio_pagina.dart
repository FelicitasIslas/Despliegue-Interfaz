import 'package:flutter/material.dart';

class InicioPagina extends StatelessWidget {
  const InicioPagina({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: const Center(
        child: Text(
          "✅ Sesión iniciada correctamente",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
