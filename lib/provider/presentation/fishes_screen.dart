import 'package:acuastate/provider/providers/fish_provider.dart';
import 'package:acuastate/provider/widgets/fishes_body.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FishesScreen extends StatelessWidget {
  const FishesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FishProvider(),
      child: const FishesBody(),
    );
  }
}
