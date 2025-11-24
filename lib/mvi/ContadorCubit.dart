import 'package:flutter_bloc/flutter_bloc.dart';
import 'ContadorState.dart';
import 'ContadorIntent.dart';

// El Cubit/Bloc procesa los Intents y emite los nuevos States (Models).
class ContadorCubit extends Cubit<ContadorState> {
  // Inicializa con el estado inicial (valor: 0).
  ContadorCubit() : super(ContadorInitial());

  // Función para procesar los Intents.
  void handleIntent(ContadorIntent intent) {
    if (intent is IncrementIntent) {
      // 1. Tomar el estado actual (state.valor).
      // 2. Calcular el nuevo estado (state.valor + 1).
      // 3. Emitir el nuevo estado (Model).
      emit(state.copyWith(valor: state.valor + 1));
    } else if (intent is DecrementIntent) {
      // Mismo proceso para decrementar.
      emit(state.copyWith(valor: state.valor - 1));
    }
    // Si tuviéramos otros Intents (Reset, Load, etc.), los manejaríamos aquí.
  }
}