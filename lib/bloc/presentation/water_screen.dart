import 'package:acuastate/bloc/blocs/water_bloc.dart';
import 'package:acuastate/bloc/widgets/water_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WaterScreen extends StatelessWidget {
  const WaterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => WaterBloc(), child: WaterBody());
  }
}
