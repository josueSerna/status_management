import 'package:acuastate/get_x/controllers/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Obx(
            () => SwitchListTile(
              title: const Text('Sonido del acuario'),
              value: controller.activeSound.value,
              onChanged: (_) => controller.alternateSound(),
            ),
          ),
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Volumen: ${(controller.volume.value * 100).toInt()}%'),
                Slider(
                  value: controller.volume.value,
                  onChanged: controller.changeVolume,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Obx(
            () => Text(
              'Nombre actual: ${controller.nameAquarium.value}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Nuevo nombre del acuario',
              border: OutlineInputBorder(),
            ),
            onSubmitted: controller.renameAquarium,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.info_outline),
            label: const Text('Mostrar snackbar sin context'),
            onPressed: () {
              Get.snackbar(
                'Aviso',
                'Esto se mostró sin usar BuildContext',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.arrow_back),
            label: const Text('Volver con Get.back()'),
            onPressed: () {
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
