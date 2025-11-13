import 'package:flutter/material.dart';
import '../../controller/login_controller.dart';
import '../moleculas/formulario_login.dart';

/// Página de inicio de sesión de la aplicación.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Se instancia el controlador directamente en el build, ya que no hay estado que mantener.
    final LoginController controller = LoginController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio de Sesión'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          // El formulario de login ahora se muestra directamente.
          child: FormularioLogin(
            onLogin: (email, password) {
              controller.login(context, email, password);
            },
          ),
        ),
      ),
    );
  }
}
