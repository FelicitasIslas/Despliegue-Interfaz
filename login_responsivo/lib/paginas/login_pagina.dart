import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../paginas/inicio_pagina.dart';
import '../paginas/registro_pagina.dart';
import '../widgets/campo_texto.dart';
import '../widgets/boton_principal.dart';

class LoginPagina extends StatefulWidget {
  const LoginPagina({super.key});

  @override
  State<LoginPagina> createState() => _LoginPaginaState();
}

class _LoginPaginaState extends State<LoginPagina> {
  final claveFormulario = GlobalKey<FormState>();
  final controladorCorreo = TextEditingController();
  final controladorContrasena = TextEditingController();

  bool ocultarContrasena = true;
  bool cargando = false;

  @override
  void dispose() {
    controladorCorreo.dispose();
    controladorContrasena.dispose();
    super.dispose();
  }

  Future<void> iniciarSesion() async {
    if (!claveFormulario.currentState!.validate()) return;

    setState(() => cargando = true);

    final prefs = await SharedPreferences.getInstance();
    final correoGuardado = prefs.getString('usuario_correo');
    final contrasenaGuardada = prefs.getString('usuario_contrasena');

    await Future.delayed(const Duration(seconds: 1)); // simulación

    setState(() => cargando = false);

    final correo = controladorCorreo.text.trim();
    final contrasena = controladorContrasena.text;

    if (!mounted) return;

    if (correo == correoGuardado && contrasena == contrasenaGuardada) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const InicioPagina()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Correo o contraseña incorrectos")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, restricciones) {
          final ancho = restricciones.maxWidth;
          final esPantallaGrande = ancho >= 900;

          final anchoTarjeta = esPantallaGrande ? 420.0 : ancho * 0.92;
          final padding = esPantallaGrande ? 28.0 : 20.0;

          return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              ),
            ),
            child: Center(
              child: SizedBox(
                width: anchoTarjeta,
                child: Card(
                  elevation: 10,
                  child: Padding(
                    padding: EdgeInsets.all(padding),
                    child: Form(
                      key: claveFormulario,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Iniciar sesión",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          CampoTexto(
                            etiqueta: "Correo",
                            hint: "correo@ejemplo.com",
                            controlador: controladorCorreo,
                            tipoTeclado: TextInputType.emailAddress,
                            validador: (valor) {
                              final v = (valor ?? "").trim();
                              if (v.isEmpty) return "Ingresa tu correo";
                              if (!v.contains("@")) return "Correo no válido";
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          CampoTexto(
                            etiqueta: "Contraseña",
                            hint: "mínimo 6 caracteres",
                            controlador: controladorContrasena,
                            esContrasena: true,
                            ocultar: ocultarContrasena,
                            alCambiarOcultar: () =>
                                setState(() => ocultarContrasena = !ocultarContrasena),
                            validador: (valor) {
                              final v = valor ?? "";
                              if (v.isEmpty) return "Ingresa tu contraseña";
                              if (v.length < 6) return "Mínimo 6 caracteres";
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          BotonPrincipal(
                            texto: "Entrar",
                            cargando: cargando,
                            alPresionar: iniciarSesion,
                          ),

                          const SizedBox(height: 12),

                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegistroPagina(),
                                ),
                              );
                            },
                            child: const Text("¿No tienes cuenta? Regístrate"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
