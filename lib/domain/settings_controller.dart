import 'package:get/get.dart';
import 'package:hive/hive.dart';

class SettingsController extends GetxController {
  final Box settingsBox = Hive.box('settings');
  final Box playerDataBox = Hive.box('playerData');

  RxBool isMusicEnabled = true.obs;
  RxBool isSfxEnabled = true.obs;
  RxInt coins = 0.obs;
  RxInt highScore = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
    loadPlayerData();
  }

  void loadSettings() {
    isMusicEnabled.value = settingsBox.get('music', defaultValue: true);
    isSfxEnabled.value = settingsBox.get('sfx', defaultValue: true);
  }

  void loadPlayerData() {
    coins.value = playerDataBox.get('coins', defaultValue: 0);
    highScore.value = playerDataBox.get('highScore', defaultValue: 0);
  }

  void toggleMusic() {
    isMusicEnabled.value = !isMusicEnabled.value;
    settingsBox.put('music', isMusicEnabled.value);
  }

  void toggleSfx() {
    isSfxEnabled.value = !isSfxEnabled.value;
    settingsBox.put('sfx', isSfxEnabled.value);
  }

  void addCoins(int amount) {
    coins.value += amount;
    playerDataBox.put('coins', coins.value);
  }

  void checkHighScore(int score) {
    if (score > highScore.value) {
      highScore.value = score;
      playerDataBox.put('highScore', highScore.value);
    }
  }
}
