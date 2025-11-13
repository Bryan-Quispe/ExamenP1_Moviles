import 'package:flutter/material.dart';

/// Una molécula que muestra la ganancia total del banco en una tarjeta destacada.
class TarjetaTotal extends StatelessWidget {
  final double totalGanado;

  const TarjetaTotal({super.key, required this.totalGanado});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.red[100], // Un color de fondo distintivo
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Ganancia Total por Intereses',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red[900],
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${totalGanado.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.red[900],
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
