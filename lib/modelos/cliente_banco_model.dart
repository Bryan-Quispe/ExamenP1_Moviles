/// Modelo para almacenar los datos iniciales de un cliente del banco.
class ClienteBanco {
  final String nombre;
  final double saldoAnterior;
  final double montoCompras;
  final double pagoDeposito;

  ClienteBanco({
    required this.nombre,
    required this.saldoAnterior,
    required this.montoCompras,
    required this.pagoDeposito,
  });
}

/// Modelo para almacenar los resultados de los cálculos de un cliente.
class CalculoCliente {
  final String nombreCliente;
  final double saldoActual;
  final double pagoMinimo;
  final double pagoParaNoIntereses;
  final bool esMoroso;

  CalculoCliente({
    required this.nombreCliente,
    required this.saldoActual,
    required this.pagoMinimo,
    required this.pagoParaNoIntereses,
    this.esMoroso = false,
  });
}
