import 'package:flutter/material.dart';

class CampoTexto extends StatelessWidget {
  final String etiqueta;
  final String hint;
  final TextEditingController controlador;
  final TextInputType? tipoTeclado;
  final String? Function(String?)? validador;

  final bool esContrasena;
  final bool ocultar;
  final VoidCallback? alCambiarOcultar;

  const CampoTexto({
    super.key,
    required this.etiqueta,
    required this.hint,
    required this.controlador,
    this.tipoTeclado,
    this.validador,
    this.esContrasena = false,
    this.ocultar = false,
    this.alCambiarOcultar,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controlador,
      keyboardType: tipoTeclado,
      validator: validador,
      obscureText: esContrasena ? ocultar : false,
      decoration: InputDecoration(
        labelText: etiqueta,
        hintText: hint,
        border: const OutlineInputBorder(),
        suffixIcon: esContrasena
            ? IconButton(
                onPressed: alCambiarOcultar,
                icon: Icon(ocultar ? Icons.visibility : Icons.visibility_off),
              )
            : null,
      ),
    );
  }
}
