import 'dart:math';
import '../models/player.dart';

enum MatchState {
  firstInnings,
  inningsBreak,
  secondInnings,
  matchEnded,
}

class BallResult {
  final int runs;
  final bool isWicket;

  BallResult({required this.runs, required this.isWicket});
}

class MatchEngine {
  static final Random _random = Random();

  // Live match state
  int runs = 0;
  int wickets = 0;
  int balls = 0;

  int target = 0;
  int totalOvers;

  MatchState state = MatchState.firstInnings;

  Player striker;

  // ✅ Store innings data (VERY IMPORTANT)
  int firstInningsRuns = 0;
  int firstInningsBalls = 0;

  int secondInningsRuns = 0;
  int secondInningsBalls = 0;

  MatchEngine({
    required this.striker,
    this.totalOvers = 20,
  });

  // 🎯 Ball simulation
  static BallResult simulateBall(Player batsman) {
    int chance = _random.nextInt(100);

    if (chance < 5) {
      return BallResult(runs: 0, isWicket: true);
    } else if (chance < 15) {
      return BallResult(runs: 6, isWicket: false);
    } else if (chance < 30) {
      return BallResult(runs: 4, isWicket: false);
    } else if (chance < 70) {
      return BallResult(runs: 1, isWicket: false);
    } else {
      return BallResult(runs: 0, isWicket: false);
    }
  }

  // ▶️ Play one ball
  BallResult playBall() {
    if (state == MatchState.matchEnded ||
        state == MatchState.inningsBreak) {
      return BallResult(runs: 0, isWicket: false);
    }

    BallResult result = simulateBall(striker);

    balls++;

    if (result.isWicket) {
      wickets++;
    } else {
      runs += result.runs;
    }

    _checkMatchProgress();

    return result;
  }

  // 🔁 Match flow logic
  void _checkMatchProgress() {
    int maxBalls = totalOvers * 6;

    // 🟡 FIRST INNINGS END
    if (state == MatchState.firstInnings &&
        (balls >= maxBalls || wickets >= 10)) {

      firstInningsRuns = runs;
      firstInningsBalls = balls;

      target = runs + 1;
      state = MatchState.inningsBreak;
      return;
    }

    // 🔵 SECOND INNINGS
    if (state == MatchState.secondInnings) {

      secondInningsRuns = runs;
      secondInningsBalls = balls;

      if (runs >= target) {
        state = MatchState.matchEnded;
        return;
      }

      if (balls >= maxBalls || wickets >= 10) {
        state = MatchState.matchEnded;
        return;
      }
    }
  }

  // 🔄 Start second innings
  void startSecondInnings(Player newStriker) {
    runs = 0;
    wickets = 0;
    balls = 0;

    striker = newStriker;
    state = MatchState.secondInnings;
  }

  // 🧠 Sim full match
  void simulateFullMatch() {
    while (state != MatchState.matchEnded) {
      if (state == MatchState.inningsBreak) break;
      playBall();
    }
  }

  // 📊 UI HELPERS

  String get score => "$runs/$wickets";

  String get oversDisplay {
    int overs = balls ~/ 6;
    int remBalls = balls % 6;
    return "$overs.$remBalls";
  }

  bool get isMatchOver => state == MatchState.matchEnded;
}