import 'package:bloc/bloc.dart';

sealed class WaterEvent {}

class DirtyWater extends WaterEvent {
  final int amount;
  DirtyWater({this.amount = 15});
}

class CleanedWater extends WaterEvent {
  final int amount;
  CleanedWater({this.amount = 10});
}

sealed class WaterState {
  final int dirtLevel;
  const WaterState({required this.dirtLevel});
}

class CleanWater extends WaterState {
  const CleanWater({required super.dirtLevel});
}

class MurkyWater extends WaterState {
  const MurkyWater({required super.dirtLevel});
}

class CriticalWater extends WaterState {
  const CriticalWater({required super.dirtLevel});
}

class WaterBloc extends Bloc<WaterEvent, WaterState> {
  WaterBloc() : super(const CleanWater(dirtLevel: 0)) {
    on<DirtyWater>(_dirty);
    on<CleanedWater>(_clean);
  }

  void _dirty(DirtyWater event, Emitter<WaterState> emit) {
    final newLevelWater = (state.dirtLevel + event.amount).clamp(0, 100);

    if (newLevelWater >= 70) {
      emit(CriticalWater(dirtLevel: newLevelWater));
    } else if (newLevelWater >= 30) {
      emit(MurkyWater(dirtLevel: newLevelWater));
    } else {
      emit(CleanWater(dirtLevel: newLevelWater));
    }
  }

  void _clean(CleanedWater event, Emitter<WaterState> emit) {
    final newLevelWater = (state.dirtLevel - event.amount).clamp(0, 100);

    if (newLevelWater >= 70) {
      emit(CriticalWater(dirtLevel: newLevelWater));
    } else if (newLevelWater >= 30) {
      emit(MurkyWater(dirtLevel: newLevelWater));
    } else {
      emit(CleanWater(dirtLevel: newLevelWater));
    }
  }
}
