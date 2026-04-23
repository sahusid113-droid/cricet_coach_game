import 'package:flutter/material.dart';
import 'dart:math';
import 'data/sample_players.dart';
import 'engine/tournament_manager.dart';
import 'screens/match_day_screen.dart';
import 'screens/points_table_screen.dart';
import 'data/sample_players.dart';
import 'screens/toss_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sports_cricket,
                size: 90, color: Colors.orangeAccent),
            const SizedBox(height: 10),
            const Text("CRICKET MANAGER",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold)),

            const SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TeamSelectionScreen()));
              },
              child: const Text("START SEASON"),
            )
          ],
        ),
      ),
    );
  }
}
class TeamSelectionScreen extends StatelessWidget {
  const TeamSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final teams = players.map((p) => p.team).toSet().toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("SELECT YOUR TEAM"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: teams.length,
        itemBuilder: (context, index) {
          final team = teams[index];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orangeAccent,
                child: Text(
                  team[0],
                  style: const TextStyle(color: Colors.black),
                ),
              ),
              title: Text(
                team,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios,
                  color: Colors.orangeAccent),

              onTap: () {
                TournamentManager().startNewTournament(team);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TournamentHubScreen(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class TournamentHubScreen extends StatefulWidget {
  const TournamentHubScreen({super.key});

  @override
  State<TournamentHubScreen> createState() => _TournamentHubScreenState();
}

class _TournamentHubScreenState extends State<TournamentHubScreen> {
  final tm = TournamentManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("TOURNAMENT HUB"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _teamCard(),
            const SizedBox(height: 30),
            _progress(),
            const Spacer(),
            _actions(context),
          ],
        ),
      ),
    );
  }

  Widget _teamCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.orangeAccent,
            child: Text(
              tm.myTeamName.isNotEmpty ? tm.myTeamName[0] : "T",
              style: const TextStyle(color: Colors.black),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            tm.myTeamName,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _progress() {
    return ValueListenableBuilder(
      valueListenable: tm.matchesPlayed,
      builder: (_, matches, __) {
        double totalMatches = tm.schedule.length.toDouble();
        double progress = (matches / totalMatches).clamp(0, 1);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("LEAGUE PROGRESS",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              color: Colors.orangeAccent,
              backgroundColor: Colors.grey[800],
            ),
            const SizedBox(height: 5),
            Text("$matches / ${tm.schedule.length} matches",
                style: const TextStyle(color: Colors.white70)),
          ],
        );
      },
    );
  }

  Widget _actions(BuildContext context) {
  return ValueListenableBuilder(
    valueListenable: tm.matchesPlayed,
    builder: (_, __, ___) {
      return Column(
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orangeAccent,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 60),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      TossScreen(opponent: tm.currentOpponent),
                ),
              ).then((_) => setState(() {}));
            },
            child: Text("PLAY VS ${tm.currentOpponent}"),
          ),

          const SizedBox(height: 15),

          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.orangeAccent),
              minimumSize: const Size(double.infinity, 55),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PointsTableScreen(),
                ),
              );
            },
            child: const Text("VIEW POINTS TABLE",
                style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}
}