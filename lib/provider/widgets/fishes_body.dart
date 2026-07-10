import 'package:acuastate/provider/providers/fish_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FishesBody extends StatelessWidget {
  const FishesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peces'),
        actions: [
          IconButton(
            icon: const Icon(Icons.timer),
            tooltip: 'Pasar el tiempo (Aumenta el hambre)',
            onPressed: () {
              context.read<FishProvider>().hangOut();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<FishProvider>(
              builder: (context, provider, child) {
                final fishes = provider.fishes;
                if (fishes.isEmpty) {
                  return const Center(child: Text('Acuario pobre :('));
                }
                return ListView.builder(
                  itemCount: fishes.length,
                  itemBuilder: (context, index) {
                    final fish = fishes[index];
                    return ListTile(
                      leading: Icon(Icons.water),
                      title: Text(fish.name),
                      subtitle: LinearProgressIndicator(
                        value: fish.hunger / 100,
                        color: fish.hunger > 70 ? Colors.red : Colors.green,
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.restaurant),
                        onPressed: () {
                          context.read<FishProvider>().feed(fish);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              icon: Icon(Icons.add),
              label: const Text('Agregar pez'),
              onPressed: () {
                final newName = 'Pez #${DateTime.now().second}';
                context.read<FishProvider>().addFish(newName);
              },
            ),
          ),
        ],
      ),
    );
  }
}
