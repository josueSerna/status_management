import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class Decoration {
  final String name;
  final int price;

  const Decoration({required this.name, required this.price});
}

final catalogProvider = Provider<List<Decoration>>((ref) {
  return [
    Decoration(name: 'Coral', price: 20),
    Decoration(name: 'Cofre del tesoro', price: 50),
    Decoration(name: 'Castillo', price: 80),
  ];
});

class CoinsNotifier extends StateNotifier<int> {
  CoinsNotifier() : super(100);

  void spend(int amount) {
    state = state - amount;
  }

  void win(int amount) {
    state = state + amount;
  }
}

final coinsProvider = StateNotifierProvider<CoinsNotifier, int>((ref) {
  return CoinsNotifier();
});

class DecorationsNotifier extends StateNotifier<List<Decoration>> {
  final Ref ref;

  DecorationsNotifier(this.ref) : super([]);

  bool buy(Decoration decoration) {
    final currentCoins = ref.read(coinsProvider);

    if (currentCoins < decoration.price) {
      return false;
    }

    ref.read(coinsProvider.notifier).spend(decoration.price);

    state = [...state, decoration];
    return true;
  }
}

final decorationsPurchasedProvider =
    StateNotifierProvider<DecorationsNotifier, List<Decoration>>((ref) {
      return DecorationsNotifier(ref);
    });
