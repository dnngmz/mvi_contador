import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'mvi/ContadorCubit.dart';
import 'mvi/ContadorIntent.dart';
import 'mvi/ContadorState.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Proporcionamos el Cubit a la aplicación.
    return BlocProvider(
      create: (_) => ContadorCubit(), // Inicializamos el Cubit
      child: MaterialApp(
        title: 'MVI Contador',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ContadorView(), // La View
      ),
    );
  }
}

// **VIEW (VISTA):** Se encarga de mostrar el estado y emitir Intents.
class ContadorView extends StatelessWidget {
  const ContadorView({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos una referencia al Cubit para poder enviar Intents.
    final cubit = context.read<ContadorCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador MVI Simple'),
      ),
      body: Center(
        // 2. Escuchamos los cambios de estado (Model) y reconstruimos la UI.
        child: BlocBuilder<ContadorCubit, ContadorState>(
          builder: (context, state) {
            // El texto es un reflejo directo del estado (Model).
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'El valor actual es:',
                ),
                Text(
                  // Accedemos al valor del Model (state.valor)
                  '${state.valor}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'decrement',
            onPressed: () {
              // 3. Cuando el usuario presiona, la View EMITE un Intent.
              cubit.handleIntent(DecrementIntent());
            },
            tooltip: 'Decrementar',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            heroTag: 'increment',
            onPressed: () {
              // 3. Cuando el usuario presiona, la View EMITE un Intent.
              cubit.handleIntent(IncrementIntent());
            },
            tooltip: 'Incrementar',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}