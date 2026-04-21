class Player {
  final String name;
  final String team;
  final String type;
  final String subType;

  int batting;
  int bowling;
  int aggression;
  int consistency;
  int power;
  int technique;

  int form;
  int fitness;
  int experience;
  int pressure;

  List<String> traits;

  Player({
    required this.name,
    required this.team,
    required this.type,
    required this.subType,
    required this.batting,
    required this.bowling,
    required this.aggression,
    required this.consistency,
    required this.power,
    required this.technique,
    required this.form,
    required this.fitness,
    required this.experience,
    required this.pressure,
    required this.traits,
  });
}