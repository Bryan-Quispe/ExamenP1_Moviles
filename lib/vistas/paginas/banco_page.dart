import 'package:flutter/material.dart';
import '../../controller/banco_controller.dart';
import '../../modelos/cliente_banco_model.dart';
import '../../presentacion/temas/esquema_color.dart';
import '../moleculas/tarjeta_cliente.dart';
import '../moleculas/tarjeta_total.dart';

/// Página que muestra los cálculos del banco para cada cliente.
class BancoPage extends StatefulWidget {
  const BancoPage({super.key});

  @override
  State<BancoPage> createState() => _BancoPageState();
}

class _BancoPageState extends State<BancoPage> {
  final _controller = BancoController();
  late List<CalculoCliente> _resultados;

  @override
  void initState() {
    super.initState();
    _resultados = _controller.calcularSaldos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados del Banco'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 80.0),
        itemCount: _resultados.length + 1,
        itemBuilder: (context, index) {
          if (index == _resultados.length) {
            return TarjetaTotal(totalGanado: _controller.totalGanadoPorIntereses);
          }
          final resultado = _resultados[index];
          return TarjetaCliente(resultado: resultado);
        },
      ),
      // Se ha modificado el botón para que no tenga icono.
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        backgroundColor: AppColors.primary,
        child: const Text('Salir'),
      ),
    );
  }
}
