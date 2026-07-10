import 'package:acuastate/Inherited_widget/presentation/ambient_screen.dart';
import 'package:acuastate/bloc/presentation/water_screen.dart';
import 'package:acuastate/get_x/presentation/settings_screen.dart';
import 'package:acuastate/presentation/widgets/menu_card.dart';
import 'package:acuastate/provider/presentation/fishes_screen.dart';
import 'package:acuastate/riverpod/presentation/shop_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AcuaState')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          MenuCard(
            title: 'Ambiente (InheritedWidget)',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AmbientScreen()),
              );
            },
          ),
          MenuCard(
            title: 'Peces (Provider)',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FishesScreen()),
              );
            },
          ),
          MenuCard(
            title: 'Calidad del agua (bloc)',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WaterScreen()),
              );
            },
          ),
          MenuCard(
            title: 'Tienda (Riverpod)',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ShopScreen()),
              );
            },
          ),
          MenuCard(
            title: 'Ajustes (GetX)',
            onTap: () {
              Get.to(() => const SettingsScreen());
            },
          ),
        ],
      ),
    );
  }
}
