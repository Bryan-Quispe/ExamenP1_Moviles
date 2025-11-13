import 'package:flutter/material.dart';
import '../vistas/paginas/banco_page.dart';

/// Controlador para la lógica de la página de inicio de sesión.
class LoginController {
  // Credenciales hardcodeadas como especificaste.
  final String _usuarioValido = 'admin';
  final String _claveValida = 'admin123';

  /// Valida las credenciales y navega a la página del banco si son correctas.
  void login(BuildContext context, String email, String password) {
    if (email == _usuarioValido && password == _claveValida) {
      // Si las credenciales son correctas, navega a la página del banco.
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const BancoPage()),
      );
    } else {
      // Si son incorrectas, muestra un mensaje de error.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: Usuario o contraseña incorrectos')),
      );
    }
  }
}
