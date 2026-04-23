class Player {
  final int id;
  final String name;
  final String team;

  final int batting;   // 0–100
  final int bowling;   // 0–100

  Player({

    required this.id,
    required this.name,
    required this.team,
    required this.batting,
    required this.bowling,
  });
}