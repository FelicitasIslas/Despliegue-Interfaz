import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegistroPagina extends StatefulWidget {
  const RegistroPagina({super.key});

  @override
  State<RegistroPagina> createState() => _RegistroPaginaState();
}

class _RegistroPaginaState extends State<RegistroPagina> {
  final claveFormulario = GlobalKey<FormState>();
  final controladorCorreo = TextEditingController();
  final controladorContrasena = TextEditingController();
  final controladorConfirmar = TextEditingController();

  bool ocultar1 = true;
  bool ocultar2 = true;
  bool guardando = false;

  @override
  void dispose() {
    controladorCorreo.dispose();
    controladorContrasena.dispose();
    controladorConfirmar.dispose();
    super.dispose();
  }

  Future<void> registrar() async {
    if (!claveFormulario.currentState!.validate()) return;

    setState(() => guardando = true);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('usuario_correo', controladorCorreo.text.trim());
    await prefs.setString('usuario_contrasena', controladorContrasena.text);

    setState(() => guardando = false);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✅ Registro guardado. Ahora inicia sesión.")),
    );

    Navigator.pop(context); // Regresa al login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: claveFormulario,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: controladorCorreo,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: "Correo",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final correo = (v ?? "").trim();
                      if (correo.isEmpty) return "Ingresa tu correo";
                      if (!correo.contains("@")) return "Correo no válido";
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: controladorContrasena,
                    obscureText: ocultar1,
                    decoration: InputDecoration(
                      labelText: "Contraseña",
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => ocultar1 = !ocultar1),
                        icon: Icon(ocultar1 ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (v) {
                      final pass = v ?? "";
                      if (pass.isEmpty) return "Ingresa tu contraseña";
                      if (pass.length < 6) return "Mínimo 6 caracteres";
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: controladorConfirmar,
                    obscureText: ocultar2,
                    decoration: InputDecoration(
                      labelText: "Confirmar contraseña",
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => ocultar2 = !ocultar2),
                        icon: Icon(ocultar2 ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (v) {
                      final confirmar = v ?? "";
                      if (confirmar.isEmpty) return "Confirma tu contraseña";
                      if (confirmar != controladorContrasena.text) {
                        return "Las contraseñas no coinciden";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: guardando ? null : registrar,
                      child: guardando
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Crear cuenta"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
