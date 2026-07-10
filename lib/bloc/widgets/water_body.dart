import 'package:acuastate/bloc/blocs/water_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WaterBody extends StatelessWidget {
  const WaterBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calidad del Agua')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: BlocBuilder<WaterBloc, WaterState>(
                  builder: (context, state) {
                    final (color, texto, icono) = switch (state) {
                      CleanWater() => (
                        Colors.blue,
                        'Agua limpia',
                        Icons.water_drop,
                      ),
                      MurkyWater() => (
                        Colors.amber,
                        'Agua turbia',
                        Icons.warning,
                      ),
                      CriticalWater() => (
                        Colors.red,
                        '¡Agua crítica!',
                        Icons.dangerous,
                      ),
                    };

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icono, size: 90, color: color),
                        const SizedBox(height: 16),
                        Text(
                          texto,
                          style: TextStyle(fontSize: 22, color: color),
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: state.dirtLevel / 100,
                          color: color,
                          minHeight: 10,
                        ),
                        Text('Suciedad: ${state.dirtLevel}%'),
                      ],
                    );
                  },
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.restaurant),
                  label: const Text('Tira comida(ensucia)'),
                  onPressed: () {
                    context.read<WaterBloc>().add(DirtyWater());
                  },
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.cleaning_services),
                  label: const Text('Limpiar tanque'),
                  onPressed: () {
                    context.read<WaterBloc>().add(CleanedWater());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
