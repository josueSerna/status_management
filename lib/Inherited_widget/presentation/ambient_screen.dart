import 'package:acuastate/Inherited_widget/provider/ambient_inherited.dart';
import 'package:acuastate/Inherited_widget/widgets/aquarium_background.dart';
import 'package:flutter/material.dart';

class AmbientScreen extends StatefulWidget {
  const AmbientScreen({super.key});

  @override
  State<AmbientScreen> createState() => _AmbientScreenState();
}

class _AmbientScreenState extends State<AmbientScreen> {
  bool _isItNight = false;

  void _alternate() {
    setState(() {
      _isItNight = !_isItNight;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AmbientInherited(
      isItNight: _isItNight,
      alternateAmbient: _alternate,
      child: Scaffold(
        appBar: AppBar(title: const Text('Control de Ambiente')),
        body: const AquariumBackground(),
      ),
    );
  }
}
