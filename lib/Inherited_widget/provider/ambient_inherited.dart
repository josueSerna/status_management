import 'package:flutter/material.dart';

class AmbientInherited extends InheritedWidget {
  final bool isItNight;
  final VoidCallback alternateAmbient;

  const AmbientInherited({
    super.key,
    required super.child,
    required this.isItNight,
    required this.alternateAmbient,
  });

  static AmbientInherited? of(BuildContext context) {
    final resultado = context
        .dependOnInheritedWidgetOfExactType<AmbientInherited>();
    assert(resultado != null, 'No hay AmbienteInherited en el árbol');
    return resultado;
  }

  @override
  bool updateShouldNotify(AmbientInherited oldWidget) {
    return isItNight != oldWidget.isItNight;
  }
}
