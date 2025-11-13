import 'package:flutter/material.dart';

/// Un widget de campo de texto reutilizable.
class CampoTexto extends StatelessWidget {
  final String etiqueta;
  final bool esClave;
  final TextEditingController? controller;

  const CampoTexto({
    super.key,
    required this.etiqueta,
    this.esClave = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: esClave,
      decoration: InputDecoration(
        labelText: etiqueta,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
