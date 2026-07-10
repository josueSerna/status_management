import 'package:acuastate/provider/models/fish.dart';
import 'package:flutter/foundation.dart';

class FishProvider with ChangeNotifier {
  final List<Fish> _fishes = [Fish(name: 'Nemo'), Fish(name: 'Dory')];

  List<Fish> get fishes => List.unmodifiable(_fishes);

  void addFish(String name) {
    _fishes.add(Fish(name: name));
    notifyListeners();
  }

  void feed(Fish fish) {
    fish.hunger = (fish.hunger - 20).clamp(0, 100);
    notifyListeners();
  }

  void hangOut() {
    for (int i = _fishes.length - 1; i >= 0; i--) {
      final fish = _fishes[i];
      fish.hunger = (fish.hunger + 10).clamp(0, 100);

      if (fish.hunger >= 100) {
        _fishes.removeAt(i);
      }
    }

    notifyListeners();
  }
}
