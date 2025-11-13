import 'package:flutter/material.dart';
import '../atom/boton_primario.dart';
import '../atom/campo_texto.dart';

/// Una molécula que representa el formulario de inicio de sesión completo.
class FormularioLogin extends StatefulWidget {
  /// Callback que se ejecuta cuando se presiona el botón de login.
  final Function(String email, String password) onLogin;

  const FormularioLogin({super.key, required this.onLogin});

  @override
  State<FormularioLogin> createState() => _FormularioLoginState();
}

class _FormularioLoginState extends State<FormularioLogin> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CampoTexto(
          etiqueta: 'Usuario',
          controller: _emailController,
        ),
        const SizedBox(height: 16),
        CampoTexto(
          etiqueta: 'Contraseña',
          esClave: true,
          controller: _passwordController,
        ),
        const SizedBox(height: 24),
        BotonPrimario(
          texto: 'Entrar',
          onPressed: () {
            // Llama al callback con los valores de los campos.
            widget.onLogin(
              _emailController.text,
              _passwordController.text,
            );
          },
        ),
      ],
    );
  }
}
