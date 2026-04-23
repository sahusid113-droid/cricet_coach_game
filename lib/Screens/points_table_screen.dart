import 'package:flutter/material.dart';
import '../engine/tournament_manager.dart';
import '../models/team_model.dart';

class PointsTableScreen extends StatelessWidget {
  const PointsTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tm = TournamentManager();
    final standings = tm.sortedStandings;
    final myTeam = tm.myTeamName;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("POINTS TABLE",
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Season 2026",
                    style: TextStyle(color: Colors.grey)),
                Text("T20 League",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 24,
                headingRowColor: MaterialStateProperty.all(Colors.grey[900]),
                columns: const [
                  DataColumn(label: Text("TEAM")),
                  DataColumn(label: Text("P")),
                  DataColumn(label: Text("W")),
                  DataColumn(label: Text("L")),
                  DataColumn(label: Text("PTS")),
                  DataColumn(label: Text("NRR")),
                ],
                rows: standings.map((team) {
                  bool isMine = team.name == myTeam;

                  return DataRow(
                    color: isMine
                        ? MaterialStateProperty.all(
                            Colors.orangeAccent.withOpacity(0.08))
                        : null,
                    cells: [
                      DataCell(Text(team.name,
                          style: TextStyle(
                              color: isMine
                                  ? Colors.orangeAccent
                                  : Colors.white,
                              fontWeight: FontWeight.bold))),
                      DataCell(Text("${team.matches}",
                          style: const TextStyle(color: Colors.white70))),
                      DataCell(Text("${team.wins}",
                          style: const TextStyle(color: Colors.greenAccent))),
                      DataCell(Text("${team.losses}",
                          style: const TextStyle(color: Colors.redAccent))),
                      DataCell(Text("${team.points}",
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold))),
                      DataCell(Text(
                        team.nrr.toStringAsFixed(2),
                        style: TextStyle(
                          color: team.nrr >= 0
                              ? Colors.greenAccent
                              : Colors.redAccent,
                        ),
                      )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}