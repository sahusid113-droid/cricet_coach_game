import 'package:flutter/material.dart';
import '../engine/tournament_manager.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tm = TournamentManager();

    final bool win = tm.lastMatchWin;

    int playerRuns = tm.lastMatchPlayerRuns;
    int opponentRuns = tm.lastMatchOpponentRuns;

    String margin = "";
    String extra = "";

    // ✅ FIXED RESULT LOGIC
    if (playerRuns == opponentRuns) {
      margin = "MATCH TIED";
    } else if (win) {
      if (tm.wasPlayerBattingFirst) {
        // Won defending
        margin = "YOU WON BY ${playerRuns - opponentRuns} RUNS";
      } else {
        // Won chasing
        int wk = 10 - tm.lastMatchPlayerWickets;
        int ballsLeft = 120 - tm.lastMatchPlayerBalls;

        margin = "YOU WON BY $wk WICKETS";

        if (ballsLeft > 0) {
          extra = "$ballsLeft BALLS LEFT";
        }
      }
    } else {
      if (tm.wasPlayerBattingFirst) {
        // Lost defending
        int wk = 10 - tm.lastMatchOpponentWickets;
        int ballsLeft = 120 - tm.lastMatchOpponentBalls;

        margin =
            "${tm.lastOpponentName.toUpperCase()} WON BY $wk WICKETS";

        if (ballsLeft > 0) {
          extra = "$ballsLeft BALLS LEFT";
        }
      } else {
        // Lost chasing
        margin =
            "${tm.lastOpponentName.toUpperCase()} WON BY ${opponentRuns - playerRuns} RUNS";
      }
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                win ? Icons.emoji_events : Icons.close,
                size: 90,
                color: win ? Colors.greenAccent : Colors.redAccent,
              ),
              const SizedBox(height: 20),

              Text(
                playerRuns == opponentRuns
                    ? "TIE"
                    : (win ? "VICTORY" : "DEFEAT"),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: playerRuns == opponentRuns
                      ? Colors.orangeAccent
                      : (win ? Colors.greenAccent : Colors.redAccent),
                ),
              ),

              const SizedBox(height: 30),

              _scoreRow(
                  tm.myTeam, playerRuns, tm.lastMatchPlayerWickets),
              const SizedBox(height: 8),
              _scoreRow(
                  tm.lastOpponentName,
                  opponentRuns,
                  tm.lastMatchOpponentWickets),

              const SizedBox(height: 30),

              Text(
                margin,
                style: const TextStyle(
                  color: Colors.orangeAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              if (extra.isNotEmpty)
                Text(
                  extra,
                  style: const TextStyle(color: Colors.grey),
                ),

              const SizedBox(height: 40),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "CONTINUE",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _scoreRow(String team, int runs, int wk) {
    return Text(
      "$team  $runs/$wk",
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 18,
      ),
    );
  }
}