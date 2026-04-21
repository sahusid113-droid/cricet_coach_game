import 'dart:math';
import '../models/player.dart';

class MatchEngine {
  static final Random _random = Random();

  // This is the core "Math" of your game
  static String simulateBall(Player batsman) {
    // Generate a random number between 0 and 100
    int chance = _random.nextInt(100);

    // Simple probability logic (We can make this much more complex later!)
    if (chance < 5) {
      return "WICKET!"; // 5% chance of out
    } else if (chance < 15) {
      return "6"; // 10% chance of a six
    } else if (chance < 30) {
      return "4"; // 15% chance of a four
    } else if (chance < 70) {
      return "1"; // 40% chance of a single
    } else {
      return "0"; // 30% chance of a dot ball
    }
  }
}