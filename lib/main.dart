import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'data/sample_players.dart';
import 'engine/match_engine.dart';
import 'engine/tournament_manager.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.sports_cricket, size: 80, color: Colors.orangeAccent),
        const Text('CRIC_MANAGER', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        const SizedBox(height: 50),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.black),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const TeamSelectionScreen())), 
          child: const Text("NEW TOURNAMENT", style: TextStyle(fontWeight: FontWeight.bold))
        ),
      ])),
    );
  }
}

class TeamSelectionScreen extends StatelessWidget {
  const TeamSelectionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final teams = players.map((p) => p.team).toSet().toList();
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(title: const Text("CHOOSE TEAM"), backgroundColor: Colors.black),
      body: ListView.builder(itemCount: teams.length, itemBuilder: (c, i) => ListTile(
        title: Text(teams[i], style: const TextStyle(color: Colors.white)),
        onTap: () {
          TournamentManager().startNewTournament(teams[i]);
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => TournamentHubScreen()));
        },
      )),
    );
  }
}

class TournamentHubScreen extends StatelessWidget {
  TournamentHubScreen({super.key}); // Removed const from call
  final tm = TournamentManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(tm.myTeam), backgroundColor: Colors.black, automaticallyImplyLeading: false),
      body: Column(children: [
        const SizedBox(height: 20),
        ValueListenableBuilder(
          valueListenable: tm.matchesPlayed,
          builder: (context, matches, _) {
            return ValueListenableBuilder(
              valueListenable: tm.wins,
              builder: (context, wins, _) {
                return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _stat("MATCHES", matches),
                  _stat("WINS", wins),
                ]);
              },
            );
          }
        ),
        const Spacer(),
        if (!tm.isTournamentOver) Padding(
          padding: const EdgeInsets.all(30.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, minimumSize: const Size(double.infinity, 60)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => TossScreen(opponent: tm.currentOpponent))),
            child: Text("PLAY VS ${tm.currentOpponent}", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ),
      ]),
    );
  }
  Widget _stat(String l, int v) => Column(children: [Text("$v", style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold)), Text(l, style: const TextStyle(color: Colors.grey))]);
}

class TossScreen extends StatefulWidget {
  final String opponent;
  const TossScreen({super.key, required this.opponent});
  @override
  State<TossScreen> createState() => _TossScreenState();
}

class _TossScreenState extends State<TossScreen> {
  String status = "Flip the coin!";
  bool showChoices = false, tossComplete = false;
  void runToss() {
    bool win = Random().nextBool();
    setState(() {
      tossComplete = true;
      if (win) { status = "You won! What's the call?"; showChoices = true; } 
      else { 
        bool cpuBat = Random().nextBool();
        status = cpuBat ? "${widget.opponent} chose to Bat" : "${widget.opponent} chose to Bowl";
        TournamentManager().performToss(!cpuBat);
        Future.delayed(const Duration(seconds: 2), () => _start());
      }
    });
  }
  void _start() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => MatchDayScreen(opponentTeam: widget.opponent)));
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: Colors.black, body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(status, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24)), const SizedBox(height: 40), if (!tossComplete) ElevatedButton(onPressed: runToss, child: const Text("FLIP COIN")), if (showChoices) ...[ElevatedButton(onPressed: () { TournamentManager().performToss(true); _start(); }, child: const Text("BAT FIRST")), const SizedBox(height: 10), ElevatedButton(onPressed: () { TournamentManager().performToss(false); _start(); }, child: const Text("CHASE"))]])));
}

class MatchDayScreen extends StatefulWidget {
  final String opponentTeam;
  const MatchDayScreen({super.key, required this.opponentTeam});
  @override
  State<MatchDayScreen> createState() => _MatchDayScreenState();
}

class _MatchDayScreenState extends State<MatchDayScreen> {
  int runs = 0, wickets = 0, balls = 0;
  String lastBall = "READY";
  bool isSimulating = false, isAutoplaying = false;
  String simScore = "0/0 - 0.0";
  final tm = TournamentManager();
  Timer? rollTimer;

  @override
  void initState() { super.initState(); if (!tm.isPlayerBattingFirst) _simOpponent(); }

  void _simOpponent() {
    setState(() { isSimulating = true; lastBall = "OPPONENT BATTING..."; });
    int ticks = 0;
    rollTimer = Timer.periodic(const Duration(milliseconds: 40), (t) {
      setState(() { simScore = "${Random().nextInt(tm.targetScore + 5)}/${Random().nextInt(10)} - ${Random().nextInt(20)}.${Random().nextInt(6)}"; ticks++; });
      if (ticks > 25) { t.cancel(); setState(() { isSimulating = false; simScore = "${tm.targetScore}/5 - 20.0"; }); _popup("TARGET SET", "Chase ${tm.targetScore}!", () => setState(() => lastBall = "CHASE STARTED")); }
    });
  }

  void _execute() {
    if (wickets >= 10 || balls >= 120 || (!tm.isPlayerBattingFirst && runs >= tm.targetScore)) return;
    setState(() {
      final res = MatchEngine.simulateBall(players[0]);
      lastBall = res; balls++;
      if (res == "WICKET!") wickets++; else runs += int.parse(res);
    });
    if ((wickets == 10 || balls == 120) || (!tm.isPlayerBattingFirst && runs >= tm.targetScore)) {
      if (tm.isPlayerBattingFirst && (wickets == 10 || balls == 120)) _popup("INNINGS DONE", "Defend $runs!", _startChase); else _finish();
    }
  }

  void _startChase() {
    setState(() { isSimulating = true; lastBall = "OPPONENT CHASE..."; });
    int ticks = 0, cR = 0, cW = 0;
    rollTimer = Timer.periodic(const Duration(milliseconds: 60), (t) {
      setState(() { cR += Random().nextInt(10); if (Random().nextInt(15) == 0) cW++; simScore = "$cR/$cW - ${((ticks*4)/6).floor()}.${(ticks*4)%6}"; ticks++; });
      if (cR > runs || cW >= 10 || ticks >= 30) { t.cancel(); _finish(cR: cR, cW: cW); }
    });
  }

  void _finish({int cR = 0, int cW = 0}) {
    int cpuF = tm.isPlayerBattingFirst ? cR : tm.targetScore;
    int cpuW = tm.isPlayerBattingFirst ? cW : 5;
    bool winStatus = tm.isPlayerBattingFirst ? (runs > cpuF) : (runs >= tm.targetScore);
    tm.recordMatchResult(isWin: winStatus, opponentName: widget.opponentTeam, pRuns: runs, pWickets: wickets, pBalls: balls, oRuns: cpuF, oWickets: cpuW);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => ResultPage()));
  }

  void _popup(String t, String m, VoidCallback onC) {
    showDialog(context: context, barrierDismissible: false, builder: (c) => AlertDialog(backgroundColor: Colors.grey[900], title: Text(t, style: const TextStyle(color: Colors.orangeAccent)), content: Text(m, style: const TextStyle(color: Colors.white)), actions: [ElevatedButton(onPressed: () { Navigator.pop(c); onC(); }, child: const Text("CONTINUE"))]));
  }

  @override
  void dispose() { rollTimer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    bool isLocked = isSimulating || isAutoplaying;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(children: [
        Container(padding: const EdgeInsets.only(top: 60, bottom: 20), color: Colors.grey[900], width: double.infinity, child: Center(child: Text(isSimulating ? simScore : "$runs/$wickets", style: const TextStyle(color: Colors.orangeAccent, fontSize: 32)))),
        const Spacer(),
        Text(lastBall, style: const TextStyle(color: Colors.white, fontSize: 40)),
        const Spacer(),
        Padding(padding: const EdgeInsets.all(30), child: Row(children: [
          Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, minimumSize: const Size(0, 60)), onPressed: isLocked ? null : _execute, child: const Text("PLAY BALL", style: TextStyle(color: Colors.black)))),
          const SizedBox(width: 10),
          Expanded(child: OutlinedButton(style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.orangeAccent), minimumSize: const Size(0, 60)), onPressed: isLocked ? null : () {
            setState(() => isAutoplaying = true);
            rollTimer = Timer.periodic(const Duration(milliseconds: 10), (t) { _execute(); if (wickets >= 10 || balls >= 120 || (!tm.isPlayerBattingFirst && runs >= tm.targetScore)) { t.cancel(); setState(() => isAutoplaying = false); } });
          }, child: const Text("SIM ALL", style: TextStyle(color: Colors.orangeAccent))))
        ]))
      ]),
    );
  }
}

class ResultPage extends StatelessWidget {
  const ResultPage({super.key}); // Removed const from call
  @override
  Widget build(BuildContext context) {
    final tm = TournamentManager();
    final bool win = tm.lastMatchWin;
    String margin = win ? (tm.isPlayerBattingFirst ? "Won by ${tm.lastMatchRuns - tm.opponentRuns} runs" : "Won by ${10 - tm.lastMatchWickets} wickets") : "Defeat";
    return Scaffold(backgroundColor: Colors.black, body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(win ? Icons.emoji_events : Icons.trending_down, color: win ? Colors.green : Colors.red, size: 80), Text(win ? "VICTORY!" : "DEFEAT", style: const TextStyle(color: Colors.white, fontSize: 40)), const SizedBox(height: 20), Text("${tm.myTeam}: ${tm.lastMatchRuns}/${tm.lastMatchWickets}", style: const TextStyle(color: Colors.grey, fontSize: 18)), Text("${tm.lastOpponentName}: ${tm.opponentRuns}/${tm.opponentWickets}", style: const TextStyle(color: Colors.grey, fontSize: 18)), const Divider(color: Colors.grey, indent: 50, endIndent: 50, height: 40), Text(margin, style: const TextStyle(color: Colors.orangeAccent, fontSize: 20)), const SizedBox(height: 50), ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("CONTINUE TO HUB"))])));
  }
}