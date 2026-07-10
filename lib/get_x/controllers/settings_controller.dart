import 'package:get/get.dart';

class SettingsController extends GetxController {
  final RxBool activeSound = true.obs;

  final RxDouble volume = 0.5.obs;

  final RxString nameAquarium = 'Mi acuario'.obs;

  void alternateSound() {
    activeSound.value = !activeSound.value;
  }

  void changeVolume(double newValue) {
    volume.value = newValue;
  }

  void renameAquarium(String newName) {
    if (newName.trim().isEmpty) return;
    nameAquarium.value = newName.trim();
  }

  @override
  void onInit() {
    super.onInit();
    debugPrintGetx('Ajustes Controller creado');
  }

  @override
  void onClose() {
    debugPrintGetx('Ajuste controller destruido');
    super.onClose();
  }

  void debugPrintGetx(String mensaje) {
    // ignore: avoid_print
    print('[GetX] $mensaje');
  }
}
