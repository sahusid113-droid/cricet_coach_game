import 'package:flutter/material.dart';
import 'dart:math';

class TournamentManager {
  static final TournamentManager _instance = TournamentManager._internal();
  factory TournamentManager() => _instance;
  TournamentManager._internal();

  // --- REACTIVE STATS (Singletons) ---
  final ValueNotifier<int> wins = ValueNotifier<int>(0);
  final ValueNotifier<int> matchesPlayed = ValueNotifier<int>(0);

  String myTeam = "";
  List<String> schedule = [];
  final List<String> allTeams = ["RCB", "MI", "CSK", "SRH", "LSG", "GT", "DC"];

  bool isPlayerBattingFirst = true;
  int targetScore = 0;

  // --- RESULT SNAPSHOTS ---
  String lastOpponentName = "";
  int lastMatchRuns = 0;
  int lastMatchWickets = 0;
  int lastMatchBalls = 0;
  int opponentRuns = 0;
  int opponentWickets = 0;
  bool lastMatchWin = false;
  int opponentScore = 0; // The actual runs the opponent made
   // opponentScore + 1

  void startNewTournament(String selectedTeam) {
    myTeam = selectedTeam;
    wins.value = 0;
    matchesPlayed.value = 0;
    schedule = allTeams.where((team) => team != selectedTeam).toList();
    schedule.shuffle(); 
  }

  void performToss(bool playerBatsFirst) {
  isPlayerBattingFirst = playerBatsFirst;
  if (!isPlayerBattingFirst) {
    // CPU bats first: set a score, then a target
    opponentScore = 140 + Random().nextInt(80);
    targetScore = opponentScore + 1;
  } else {
    opponentScore = 0;
    targetScore = 0;
  }
}

  void recordMatchResult({
    required bool isWin,
    required String opponentName,
    required int pRuns,
    required int pWickets,
    required int pBalls,
    required int oRuns,
    required int oWickets,
  }) {
    // 1. Commit snapshots
    lastMatchWin = isWin;
    lastOpponentName = opponentName;
    lastMatchRuns = pRuns;
    lastMatchWickets = pWickets;
    lastMatchBalls = pBalls;
    opponentRuns = oRuns;
    opponentWickets = oWickets;

    // 2. Increment stats (Triggering UI update)
    matchesPlayed.value++;
    if (isWin) {
      wins.value++;
    }
    
    debugPrint("MATCH RECORDED: Win: $isWin | Total Wins: ${wins.value}");
  }

  String get currentOpponent => matchesPlayed.value < schedule.length ? schedule[matchesPlayed.value] : "Finals";
  bool get isTournamentOver => matchesPlayed.value >= schedule.length;
}