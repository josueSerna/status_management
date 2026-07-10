import 'package:acuastate/Inherited_widget/provider/ambient_inherited.dart';
import 'package:flutter/material.dart';

class AquariumBackground extends StatelessWidget {
  const AquariumBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final ambient = AmbientInherited.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      color: ambient!.isItNight ? Colors.indigo.shade900 : Colors.cyan.shade200,
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              ambient.isItNight ? Icons.nightlight_round : Icons.wb_sunny,
              size: 80,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            Text(
              ambient.isItNight ? 'Modo Noche' : 'Modo Día',
              style: const TextStyle(fontSize: 22, color: Colors.white),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: ambient.alternateAmbient,
              child: const Text('Cambiar ambiente'),
            ),
          ],
        ),
      ),
    );
  }
}
