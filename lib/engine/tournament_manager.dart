import 'package:flutter/material.dart';
import 'dart:math';
import '../models/team_model.dart';

class TournamentManager {
  // Singleton
  static final TournamentManager _instance = TournamentManager._internal();
  factory TournamentManager() => _instance;
  TournamentManager._internal();

  // --- STATE ---
  final ValueNotifier<int> wins = ValueNotifier<int>(0);
  final ValueNotifier<int> matchesPlayed = ValueNotifier<int>(0);

  List<Team> teams = [];
  String myTeamName = "";
  List<String> schedule = [];

  bool isPlayerBattingFirst = true;
  int opponentScore = 0;
  int targetScore = 0;

  // --- LAST MATCH ---
  String lastOpponentName = "";
  bool lastMatchWin = false;

  int lastMatchPlayerRuns = 0;
  int lastMatchPlayerWickets = 0;
  int lastMatchPlayerBalls = 0;

  int lastMatchOpponentRuns = 0;
  int lastMatchOpponentWickets = 0;
  int lastMatchOpponentBalls = 0;

  bool wasPlayerBattingFirst = false;

  // --- KNOCKOUT ---
  List<Team> top4 = [];
  String semiFinalOpponent = "";
  String finalOpponent = "";
  bool wonSemi = false;

  // --- START TOURNAMENT ---
  void startNewTournament(String selectedTeam) {
    myTeamName = selectedTeam;

    wins.value = 0;
    matchesPlayed.value = 0;

    opponentScore = 0;
    targetScore = 0;

    // Reset knockout
    top4.clear();
    semiFinalOpponent = "";
    finalOpponent = "";
    wonSemi = false;

   final teamNames = [
  "RCB",
  "MI",
  "CSK",
  "SRH",
  "LSG",
  "GT",
  "DC",
  "RR",
  "KKR",
  "PBKS",
];
    teams = teamNames.map((name) => Team(name)).toList();

    schedule = teamNames.where((t) => t != selectedTeam).toList();
    schedule.shuffle();
  }

  // --- RESET ---
  void resetTournament() {
    teams.clear();
    schedule.clear();
    top4.clear();

    wins.value = 0;
    matchesPlayed.value = 0;

    opponentScore = 0;
    targetScore = 0;

    semiFinalOpponent = "";
    finalOpponent = "";
    wonSemi = false;
  }

  // --- TOSS ---
  void performToss(bool playerBatsFirst) {
    isPlayerBattingFirst = playerBatsFirst;

    // Reset scores EVERY MATCH
    opponentScore = 0;
    targetScore = 0;
  }

  // --- RECORD RESULT ---
  void recordMatchResult({
  required bool isWin,
  required String opponentName,
  required int pRuns,
  required int pWickets,
  required int pBalls,
  required int oRuns,
  required int oWickets,
  required int oBalls,
}) {
  lastMatchWin = isWin;
  lastOpponentName = opponentName;

  lastMatchPlayerRuns = pRuns;
  lastMatchPlayerWickets = pWickets;
  lastMatchPlayerBalls = pBalls;

  lastMatchOpponentRuns = oRuns;
  lastMatchOpponentWickets = oWickets;
  lastMatchOpponentBalls = oBalls;

  wasPlayerBattingFirst = isPlayerBattingFirst;

  matchesPlayed.value++;
  if (isWin) wins.value++;

  // 🔥 Get teams
  Team myTeam = teams.firstWhere((t) => t.name == myTeamName);
  Team opponent = teams.firstWhere((t) => t.name == opponentName);

  // 🔥 Update stats CORRECTLY
  _updateStats(myTeam, pRuns, pBalls, oRuns, oBalls, isWin);
  _updateStats(opponent, oRuns, oBalls, pRuns, pBalls, !isWin);

  // 🔥 Sim other matches
  _simOtherLeagueGames(opponentName);

  // Semi tracking
  if (matchesPlayed.value == 7) {
    wonSemi = isWin;
  }
}

  // --- UPDATE TEAM ---
void _updateStats(
  Team t,
  int runsFor,
  int ballsFaced,
  int runsAgainst,
  int ballsBowled,
  bool isWin,
) {
  // Basic match stats
  t.matches += 1;

  if (isWin) {
    t.wins += 1;
    t.points += 2;
  } else {
    t.losses += 1;
  }

  // ✅ IMPORTANT: accumulate totals (NOT overwrite)
  t.runsFor += runsFor;
  t.ballsFaced += ballsFaced;

  t.runsAgainst += runsAgainst;
  t.ballsBowled += ballsBowled;

  // ✅ Recalculate NRR correctly
  t.updateNRR();
}
  // --- SIMULATE OTHER MATCHES ---
void _simOtherLeagueGames(String currentOpponent) {
  List<Team> others = teams
      .where((t) => t.name != myTeamName && t.name != currentOpponent)
      .toList();

  others.shuffle();

  for (int i = 0; i < others.length - 1; i += 2) {
    Team t1 = others[i];
    Team t2 = others[i + 1];

    int r1 = 140 + Random().nextInt(50);
    int r2 = 140 + Random().nextInt(50);

    int b1 = 120;
    int b2 = 120;

    bool t1Wins = r1 > r2;

    // ✅ ONLY THIS — nothing else
    _updateStats(t1, r1, b1, r2, b2, t1Wins);
    _updateStats(t2, r2, b2, r1, b1, !t1Wins);
  }
}

  // --- STANDINGS ---
  List<Team> get sortedStandings {
    List<Team> sorted = List.from(teams);

    sorted.sort((a, b) {
      if (b.points != a.points) return b.points.compareTo(a.points);
      return b.nrr.compareTo(a.nrr);
    });

    return sorted;
  }

  // --- CURRENT OPPONENT ---
  String get currentOpponent {
    int m = matchesPlayed.value;

    if (m < schedule.length) return schedule[m];

    if (m == schedule.length) return _getSemiOpponent();

    if (m == schedule.length + 1 && wonSemi) {
      return _getFinalOpponent();
    }

    return "Finished";
  }

  // --- SEMI FINAL ---
  String _getSemiOpponent() {
    if (top4.isEmpty) {
      top4 = sortedStandings.take(4).toList();

      int myRank = top4.indexWhere((t) => t.name == myTeamName);

      if (myRank == -1) return "Eliminated";

      if (myRank == 0) semiFinalOpponent = top4[3].name;
      else if (myRank == 3) semiFinalOpponent = top4[0].name;
      else if (myRank == 1) semiFinalOpponent = top4[2].name;
      else if (myRank == 2) semiFinalOpponent = top4[1].name;
    }

    return semiFinalOpponent;
  }

  // --- FINAL ---
  String _getFinalOpponent() {
    if (finalOpponent.isEmpty) {
      List<String> others = top4.map((t) => t.name).toList();

      others.remove(myTeamName);
      others.remove(semiFinalOpponent);

      if (others.isEmpty) return "TBD";

      finalOpponent = others[Random().nextInt(others.length)];
    }

    return finalOpponent;
  }

  // --- TOURNAMENT END ---
  bool get isTournamentOver {
    int m = matchesPlayed.value;

    if (m < schedule.length) return false;
    if (m == schedule.length && semiFinalOpponent == "Eliminated") return true;
    if (m == schedule.length + 1 && !wonSemi) return true;
    if (m == schedule.length + 2) return true;

    return false;
  }

  // --- HELPERS ---
  String get myTeam => myTeamName;
  int get opponentRuns => lastMatchOpponentRuns;
  int get opponentWickets => lastMatchOpponentWickets;
}