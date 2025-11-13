import 'package:flutter/material.dart';
import '../../modelos/cliente_banco_model.dart';

/// Una molécula que muestra la información de un cliente en una tarjeta.
class TarjetaCliente extends StatelessWidget {
  final CalculoCliente resultado;

  const TarjetaCliente({super.key, required this.resultado});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        // Se usa el borde para indicar visualmente si el cliente es moroso.
        side: BorderSide(
          color: resultado.esMoroso ? Colors.orange.shade300 : Colors.transparent,
          width: 1.5,
        ),
      ),
      // Se ha eliminado el icono (leading) para un diseño más limpio.
      child: ListTile(
        isThreeLine: true,
        title: Text(resultado.nombreCliente, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          'Saldo Actual: \$${resultado.saldoActual.toStringAsFixed(2)}\n'
          'Pago Mínimo: \$${resultado.pagoMinimo.toStringAsFixed(2)}\n'
          'No generar intereses: \$${resultado.pagoParaNoIntereses.toStringAsFixed(2)}'
        ),
      ),
    );
  }
}
