import 'package:get/get.dart';
import 'package:hive/hive.dart';

class LevelService {
  final Box storage = Hive.box("storage");
  
  final totalLevels = 6;
  var currentLevel = 0.obs;
  
  // Key for storing the completed level number
  static const String _completedLevelKey = 'completedLevel';
  
  // Get the highest completed level number
  int getCompletedLevel() {
    return storage.get(_completedLevelKey, defaultValue: 0);
  }
  
  // Save the completed level number
  void saveCompletedLevel(int levelNumber) {
    storage.put(_completedLevelKey, levelNumber);
  }
  

  bool isLevelUnlocked(int levelIndex) {
    if (levelIndex == 0) return true; // Level 1 (index 0) is always unlocked
    int completed = getCompletedLevel();

    return levelIndex <= completed; // Unlock up to and including the completed level
  }
}