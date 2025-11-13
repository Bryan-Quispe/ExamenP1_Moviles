import 'package:flutter/material.dart';
import 'presentacion/temas/tema_general.dart';
import 'vistas/paginas/login_page.dart';

void main() {
  runApp(const MiAplicacion());
}

/// Widget principal de la aplicación.
class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App MVC Básica',
      debugShowCheckedModeBanner: false, // Oculta el banner de "Debug"
      theme: AppTheme.lightTheme, // Aplica el tema claro que definimos
      home: const LoginPage(), // La página de inicio es el login
    );
  }
}
