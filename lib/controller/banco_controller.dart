import '../modelos/cliente_banco_model.dart';

/// Controlador para la lógica de negocio del banco.
class BancoController {
  // Arreglo (lista) con los datos de los clientes.
  final List<ClienteBanco> _clientes = [
    // Cliente 1: Paga todo, no es moroso.
    ClienteBanco(
      nombre: 'Ricardo',
      saldoAnterior: 1000,
      montoCompras: 500,
      pagoDeposito: 1500, // Paga el total de su deuda anterior + compras
    ),
    // Cliente 2: Paga muy poco, es moroso y se le aplicarán cargos.
    ClienteBanco(
      nombre: 'Luis',
      saldoAnterior: 2000,
      montoCompras: 1000,
      pagoDeposito: 100, // Su pago es menor al 15% del saldo anterior (2000 * 0.15 = 300)
    ),
    // Cliente 3: Paga más del mínimo pero no todo.
    ClienteBanco(
      nombre: 'Ana',
      saldoAnterior: 5000,
      montoCompras: 2000,
      pagoDeposito: 3000, // Su pago es mayor al 15% de 5000, no es morosa.
    ),
  ];

  // Variable para el total ganado por intereses de clientes morosos.
  double totalGanadoPorIntereses = 0.0;

  /// Procesa la lista de clientes y devuelve los cálculos según las reglas.
  List<CalculoCliente> calcularSaldos() {
    totalGanadoPorIntereses = 0.0; // Reinicia el contador cada vez que se calcula
    List<CalculoCliente> resultados = [];

    for (var cliente in _clientes) {
      double saldoActual;
      bool esMoroso = false;

      // --- LÓGICA DEL CÁLCULO DETALLADA ---

      // 1. Se determina si el cliente es moroso. 
      // Condición: El pago depositado es menor al pago mínimo requerido sobre el saldo anterior (15%).
      if (cliente.pagoDeposito < (cliente.saldoAnterior * 0.15)) {
        esMoroso = true;
      }

      // 2. Se calcula el SALDO ACTUAL.
      // Saldo base = saldo anterior + compras - pago depositado.
      double saldoBase = cliente.saldoAnterior + cliente.montoCompras - cliente.pagoDeposito;

      if (esMoroso) {
        // Si es moroso, se aplican los cargos especificados.
        double intereses = saldoBase * 0.12; // 12% de intereses
        double multa = 200.0;              // $200 de multa
        saldoActual = saldoBase + intereses + multa;

        // Se acumula la ganancia del banco.
        totalGanadoPorIntereses += intereses + multa;
      } else {
        // Si no es moroso, el saldo actual no tiene cargos extra.
        saldoActual = saldoBase;
      }

      // 3. Se calculan los pagos requeridos sobre el SALDO ACTUAL ya calculado.
      double pagoMinimo = saldoActual * 0.15; // 15% del saldo actual
      double pagoParaNoIntereses = saldoActual * 0.85; // 85% del saldo actual

      // 4. Se guarda el resultado final.
      resultados.add(CalculoCliente(
        nombreCliente: cliente.nombre,
        saldoActual: saldoActual,
        pagoMinimo: pagoMinimo,
        pagoParaNoIntereses: pagoParaNoIntereses,
        esMoroso: esMoroso,
      ));
    }

    return resultados;
  }
}
