import 'dart:math';
import 'package:flutter/material.dart';
import 'match_day_screen.dart';
import '../engine/tournament_manager.dart';

class TossScreen extends StatefulWidget {
  final String opponent;
  const TossScreen({super.key, required this.opponent});

  @override
  State<TossScreen> createState() => _TossScreenState();
}

class _TossScreenState extends State<TossScreen> {
  String status = "Flip the coin!";
  bool showChoices = false, tossComplete = false;
  final tm = TournamentManager(); // Instance of our Data Manager

  void runToss() {
    bool win = Random().nextBool();
    setState(() {
      tossComplete = true;
      if (win) {
        status = "You won! What's the call?";
        showChoices = true;
      } else {
        bool cpuBat = Random().nextBool();
        status = cpuBat 
            ? "${widget.opponent} chose to Bat" 
            : "${widget.opponent} chose to Bowl";
        
        // --- LOGIC: If CPU bats, you are NOT batting first ---
        tm.isPlayerBattingFirst = !cpuBat; 
        
        // Give the user 2 seconds to read the decision before starting
        Future.delayed(const Duration(seconds: 2), () => _start());
      }
    });
  }

  // --- THE DATA PURGE (The Fix) ---
void _start() {
  setState(() {
    tm.targetScore = 0;
    tm.opponentScore = 0;

    // ✅ STORE ORIGINAL DECISION
    tm.wasPlayerBattingFirst = tm.isPlayerBattingFirst;
  });

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (c) => MatchDayScreen(opponentTeam: widget.opponent),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            Text(status, 
                textAlign: TextAlign.center, 
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            
            if (!tossComplete) 
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
                onPressed: runToss, 
                child: const Text("FLIP COIN", style: TextStyle(color: Colors.black))
              ),
              
            if (showChoices) ...[
              ElevatedButton(
                onPressed: () { 
                  tm.isPlayerBattingFirst = true; // User chose to Bat
                  _start(); 
                }, 
                child: const Text("BAT FIRST")
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () { 
                  tm.isPlayerBattingFirst = false; // User chose to Bowl/Chase
                  _start(); 
                }, 
                child: const Text("CHASE")
              )
            ]
          ]
        )
      )
    );
  }
}