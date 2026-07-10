import 'package:acuastate/riverpod/providers/shop_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coins = ref.watch(coinsProvider);
    final catalog = ref.watch(catalogProvider);
    final purchased = ref.watch(decorationsPurchasedProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tienda de decoraciones'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text('$coins', style: const TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          ...catalog.map((decoration) {
            final nowPurchased = purchased.contains(decoration);
            return ListTile(
              title: Text(decoration.name),
              subtitle: Text('${decoration.price} monedas'),
              trailing: nowPurchased
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : ElevatedButton(
                      onPressed: () {
                        final success = ref
                            .read(decorationsPurchasedProvider.notifier)
                            .buy(decoration);

                        if (!success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No te alcanzan las monedas'),
                            ),
                          );
                        }
                      },
                      child: const Text('Comprar'),
                    ),
            );
          }),
          const Divider(),
          ListTile(
            title: const Text('Ganar 30 monedas(Trabajo temporal)'),
            trailing: IconButton(
              onPressed: () {
                ref.read(coinsProvider.notifier).win(30);
              },
              icon: const Icon(Icons.add_circle, color: Colors.amber),
            ),
          ),
        ],
      ),
    );
  }
}
