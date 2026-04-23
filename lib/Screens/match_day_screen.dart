import 'package:flutter/material.dart';
import '../engine/match_engine.dart';
import '../engine/tournament_manager.dart';
import '../models/player.dart';
import 'results_screen.dart';

class MatchDayScreen extends StatefulWidget {
  final String opponentTeam;
  const MatchDayScreen({super.key, required this.opponentTeam});

  @override
  State<MatchDayScreen> createState() => _MatchDayScreenState();
}

class _MatchDayScreenState extends State<MatchDayScreen> {
  final tm = TournamentManager();

  late MatchEngine engine;

  bool isSimulating = false;
  String commentary = "";

  // ✅ DEFAULT PLAYER (FIX FOR YOUR ERROR)
  Player getDefaultPlayer() {
    return Player(

      id: 0,
      name: "Player",
      team: "User Team",

      batting: 50,
      bowling: 30,

    );
  }

  @override
  void initState() {
    super.initState();
    engine = MatchEngine(striker: getDefaultPlayer());
  }

  // ▶️ PLAY BALL
  void playBall() {
    if (engine.isMatchOver) return;

    setState(() {
      BallResult result = engine.playBall();

      if (result.isWicket) {
        commentary = "WICKET!";
      } else if (result.runs == 6) {
        commentary = "SIX!";
      } else if (result.runs == 4) {
        commentary = "FOUR!";
      } else if (result.runs == 0) {
        commentary = "DOT BALL";
      } else {
        commentary = "${result.runs} RUN";
      }
    });

    _handleStateChange();
  }

  // ⏩ SIMULATE ALL
  void simAll() async {
    if (isSimulating || engine.isMatchOver) return;

    setState(() => isSimulating = true);

    while (!engine.isMatchOver) {
      if (engine.state == MatchState.inningsBreak) break;

      setState(() {
        BallResult result = engine.playBall();

        if (result.isWicket) {
          commentary = "WICKET!";
        } else {
          commentary = "${result.runs} run";
        }
      });

      await Future.delayed(const Duration(milliseconds: 50));
    }

    setState(() => isSimulating = false);

    _handleStateChange();
  }

  // 🔁 HANDLE STATE CHANGES
  void _handleStateChange() {
    if (engine.state == MatchState.inningsBreak) {
      _showInningsBreak();
    } else if (engine.state == MatchState.matchEnded) {
      _finish();
    }
  }

  // 🧾 INNINGS BREAK POPUP
  void _showInningsBreak() {
  tm.targetScore = engine.runs + 1;
  tm.opponentScore = engine.runs;

  bool playerBattedFirst = tm.wasPlayerBattingFirst;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (c) => AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text(
        playerBattedFirst ? "INNINGS OVER" : "TARGET SET",
      ),
      content: Text(
        playerBattedFirst
            ? "You set a target of ${tm.targetScore}"
            : "${widget.opponentTeam} set a target of ${tm.targetScore}",
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(c);
            _startSecondInnings();
          },
          child: Text(
            playerBattedFirst ? "START DEFENDING" : "START CHASE",
          ),
        ),
      ],
    ),
  );
}

  // 🔄 START SECOND INNINGS
void _startSecondInnings() {
  setState(() {
    engine.startSecondInnings(getDefaultPlayer());
  });

  // ✅ If player batted first → CPU should chase
  if (tm.wasPlayerBattingFirst) {
    Future.delayed(const Duration(milliseconds: 300), () {
      simAll();
    });
  }
}

  // 🏁 MATCH FINISH
void _finish() {
  int playerRuns;
  int playerBalls;
  int opponentRuns;
  int opponentBalls;

  if (tm.wasPlayerBattingFirst) {
    // Player batted first
    playerRuns = engine.firstInningsRuns;
    playerBalls = engine.firstInningsBalls;

    opponentRuns = engine.secondInningsRuns;
    opponentBalls = engine.secondInningsBalls;
  } else {
    // Player chased
    opponentRuns = engine.firstInningsRuns;
    opponentBalls = engine.firstInningsBalls;

    playerRuns = engine.secondInningsRuns;
    playerBalls = engine.secondInningsBalls;
  }

  bool win = playerRuns > opponentRuns;

  tm.recordMatchResult(
    isWin: win,
    opponentName: widget.opponentTeam,
    pRuns: playerRuns,
    pWickets: 5,
    pBalls: playerBalls,
    oRuns: opponentRuns,
    oWickets: 5,
    oBalls: opponentBalls,
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (c) => const ResultPage()),
  );
  print("PLAYER: $playerRuns in $playerBalls balls");
print("OPP: $opponentRuns in $opponentBalls balls");
}

  @override
  Widget build(BuildContext context) {
    String statusLabel = "";

bool playerBattingNow =
    (tm.wasPlayerBattingFirst && engine.state == MatchState.firstInnings) ||
    (!tm.wasPlayerBattingFirst && engine.state == MatchState.secondInnings);

if (engine.state == MatchState.firstInnings) {
  statusLabel = playerBattingNow
      ? "SET A TARGET FOR ${widget.opponentTeam}"
      : "${widget.opponentTeam.toUpperCase()} IS BATTING";
} else {
  int diff = (engine.target - engine.runs).clamp(0, 1000);

  statusLabel = playerBattingNow
      ? "YOU NEED $diff RUNS"
      : "${widget.opponentTeam.toUpperCase()} NEEDS $diff RUNS";
}

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 50),

            Text("VS ${widget.opponentTeam.toUpperCase()}",
                style: const TextStyle(color: Colors.grey, letterSpacing: 3)),

            const SizedBox(height: 20),

            // SCORE
            Text(engine.score,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 80,
                    fontWeight: FontWeight.bold)),

            Text("${engine.oversDisplay} OVERS",
                style: const TextStyle(
                    color: Colors.orangeAccent, fontSize: 22)),

            const SizedBox(height: 20),

            Text(commentary,
                style: const TextStyle(color: Colors.white)),

            const SizedBox(height: 20),

            Text(statusLabel,
                style: const TextStyle(color: Colors.orangeAccent)),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (isSimulating ||
                              engine.isMatchOver ||
                              !tm.isPlayerBattingFirst)
                          ? null
                          : playBall,
                      child: const Text("PLAY BALL"),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: OutlinedButton(
                      onPressed:
                          (isSimulating || engine.isMatchOver) ? null : simAll,
                      child: Text(
                        isSimulating ? "SIMULATING..." : "SIM ALL",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}