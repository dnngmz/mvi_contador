// **MODEL (ESTADO):** Objeto inmutable que representa el estado de la UI.
class ContadorState {
  final int valor;

  // Constructor que inicializa el estado.
  const ContadorState({required this.valor});

  // Función para crear un nuevo estado a partir del actual (porque es inmutable).
  ContadorState copyWith({int? valor}) {
    return ContadorState(
      valor: valor ?? this.valor,
    );
  }
}

// Estado inicial cuando se abre la app.
class ContadorInitial extends ContadorState {
  ContadorInitial() : super(valor: 0);
}