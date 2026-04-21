class Team {
  final String name;
  int matches = 0;
  int wins = 0;
  int losses = 0;
  int points = 0;
  
  // NRR Stats
  double runsScored = 0;
  double oversFaced = 0;
  double runsConceded = 0;
  double oversBowled = 0;

  Team(this.name);

  double get nrr {
    if (oversFaced == 0 || oversBowled == 0) return 0.0;
    double battingAvg = runsScored / oversFaced;
    double bowlingAvg = runsConceded / oversBowled;
    return battingAvg - bowlingAvg;
  }
}