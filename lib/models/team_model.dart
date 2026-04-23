class Team {
  final String name;

  int matches = 0;
  int wins = 0;
  int losses = 0;
  int points = 0;

  int runsFor = 0;
  int ballsFaced = 0;
  int runsAgainst = 0;
  int ballsBowled = 0;

  double nrr = 0.0;

  Team(this.name);

  void updateNRR() {
    double oversFaced = ballsFaced / 6.0;
    double oversBowled = ballsBowled / 6.0;

    double runRateFor = oversFaced > 0 ? runsFor / oversFaced : 0;
    double runRateAgainst = oversBowled > 0 ? runsAgainst / oversBowled : 0;

    nrr = runRateFor - runRateAgainst;
  }
}