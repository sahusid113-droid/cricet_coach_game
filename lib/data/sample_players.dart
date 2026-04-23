import '../models/player.dart';

final List<Player> players = [
  // 🟥 RCB - Royal Challengers Bengaluru
  Player(id: 1, name: "Virat Kohli", team: "RCB", batting: 96, bowling: 10),
  Player(id: 2, name: "Rajat Patidar", team: "RCB", batting: 88, bowling: 0),
  Player(id: 3, name: "Phil Salt", team: "RCB", batting: 91, bowling: 0),
  Player(id: 4, name: "Jitesh Sharma", team: "RCB", batting: 82, bowling: 0),
  Player(id: 5, name: "Krunal Pandya", team: "RCB", batting: 78, bowling: 84),
  Player(id: 6, name: "Tim David", team: "RCB", batting: 85, bowling: 40),
  Player(id: 7, name: "Bhuvneshwar Kumar", team: "RCB", batting: 30, bowling: 88),
  Player(id: 8, name: "Josh Hazlewood", team: "RCB", batting: 15, bowling: 92),
  Player(id: 9, name: "Yash Dayal", team: "RCB", batting: 10, bowling: 85),
  Player(id: 10, name: "Nuwan Thushara", team: "RCB", batting: 10, bowling: 86),
  Player(id: 11, name: "Suyash Sharma", team: "RCB", batting: 10, bowling: 87),

  // 🔵 MI - Mumbai Indians
  Player(id: 12, name: "Hardik Pandya", team: "MI", batting: 88, bowling: 82),
  Player(id: 13, name: "Rohit Sharma", team: "MI", batting: 90, bowling: 0),
  Player(id: 14, name: "Quinton de Kock", team: "MI", batting: 92, bowling: 0),
  Player(id: 15, name: "Suryakumar Yadav", team: "MI", batting: 98, bowling: 0),
  Player(id: 16, name: "Tilak Varma", team: "MI", batting: 87, bowling: 45),
  Player(id: 17, name: "Sherfane Rutherford", team: "MI", batting: 80, bowling: 65),
  Player(id: 18, name: "Mitchell Santner", team: "MI", batting: 70, bowling: 88),
  Player(id: 19, name: "Jasprit Bumrah", team: "MI", batting: 20, bowling: 99),
  Player(id: 20, name: "Trent Boult", team: "MI", batting: 25, bowling: 91),
  Player(id: 21, name: "Deepak Chahar", team: "MI", batting: 60, bowling: 85),
  Player(id: 22, name: "AM Ghazanfar", team: "MI", batting: 10, bowling: 85),

  // 🟡 CSK - Chennai Super Kings
  Player(id: 23, name: "Ruturaj Gaikwad", team: "CSK", batting: 94, bowling: 0),
  Player(id: 24, name: "Sanju Samson", team: "CSK", batting: 92, bowling: 0),
  Player(id: 25, name: "Shivam Dube", team: "CSK", batting: 89, bowling: 60),
  Player(id: 26, name: "MS Dhoni", team: "CSK", batting: 85, bowling: 0),
  Player(id: 27, name: "Dewald Brevis", team: "CSK", batting: 84, bowling: 30),
  Player(id: 28, name: "Jamie Overton", team: "CSK", batting: 65, bowling: 85),
  Player(id: 29, name: "Matthew Short", team: "CSK", batting: 82, bowling: 70),
  Player(id: 30, name: "Khaleel Ahmed", team: "CSK", batting: 15, bowling: 86),
  Player(id: 31, name: "Noor Ahmad", team: "CSK", batting: 10, bowling: 90),
  Player(id: 32, name: "Mukesh Choudhary", team: "CSK", batting: 10, bowling: 82),
  Player(id: 33, name: "Rahul Chahar", team: "CSK", batting: 15, bowling: 84),

  // 🟣 KKR - Kolkata Knight Riders
  Player(id: 34, name: "Ajinkya Rahane", team: "KKR", batting: 82, bowling: 0),
  Player(id: 35, name: "Rinku Singh", team: "KKR", batting: 92, bowling: 0),
  Player(id: 36, name: "Cameron Green", team: "KKR", batting: 90, bowling: 82),
  Player(id: 37, name: "Sunil Narine", team: "KKR", batting: 85, bowling: 92),
  Player(id: 38, name: "Matheesha Pathirana", team: "KKR", batting: 10, bowling: 95),
  Player(id: 39, name: "Varun Chakaravarthy", team: "KKR", batting: 10, bowling: 90),
  Player(id: 40, name: "Andre Russell", team: "KKR", batting: 88, bowling: 86),
  Player(id: 41, name: "Harshit Rana", team: "KKR", batting: 35, bowling: 87),
  Player(id: 42, name: "Umran Malik", team: "KKR", batting: 10, bowling: 86),
  Player(id: 43, name: "Rovman Powell", team: "KKR", batting: 84, bowling: 0),
  Player(id: 44, name: "Ramandeep Singh", team: "KKR", batting: 78, bowling: 72),

  // 🏁 SRH - Sunrisers Hyderabad
  Player(id: 45, name: "Pat Cummins", team: "SRH", batting: 72, bowling: 92),
  Player(id: 46, name: "Heinrich Klaasen", team: "SRH", batting: 94, bowling: 0),
  Player(id: 47, name: "Travis Head", team: "SRH", batting: 95, bowling: 35),
  Player(id: 48, name: "Abhishek Sharma", team: "SRH", batting: 92, bowling: 68),
  Player(id: 49, name: "Nitish Kumar Reddy", team: "SRH", batting: 85, bowling: 78),
  Player(id: 50, name: "Ishan Kishan", team: "SRH", batting: 88, bowling: 0),
  Player(id: 51, name: "Harshal Patel", team: "SRH", batting: 40, bowling: 88),
  Player(id: 52, name: "Liam Livingstone", team: "SRH", batting: 89, bowling: 78),
  Player(id: 53, name: "Brydon Carse", team: "SRH", batting: 25, bowling: 86),
  Player(id: 54, name: "Kamindu Mendis", team: "SRH", batting: 80, bowling: 75),
  Player(id: 55, name: "Adam Zampa", team: "SRH", batting: 15, bowling: 89),

  // 🌸 RR - Rajasthan Royals
  Player(id: 56, name: "Yashasvi Jaiswal", team: "RR", batting: 94, bowling: 0),
  Player(id: 57, name: "Riyan Parag", team: "RR", batting: 89, bowling: 72),
  Player(id: 58, name: "Dhruv Jurel", team: "RR", batting: 86, bowling: 0),
  Player(id: 59, name: "Ravindra Jadeja", team: "RR", batting: 82, bowling: 90),
  Player(id: 60, name: "Sam Curran", team: "RR", batting: 80, bowling: 86),
  Player(id: 61, name: "Jofra Archer", team: "RR", batting: 45, bowling: 92),
  Player(id: 62, name: "Ravi Bishnoi", team: "RR", batting: 15, bowling: 91),
  Player(id: 63, name: "Sandeep Sharma", team: "RR", batting: 20, bowling: 87),
  Player(id: 64, name: "Shimron Hetmyer", team: "RR", batting: 86, bowling: 0),
  Player(id: 65, name: "Vaibhav Sooryavanshi", team: "RR", batting: 82, bowling: 0),
  Player(id: 66, name: "Kuldeep Sen", team: "RR", batting: 15, bowling: 84),

  // 🏙️ DC - Delhi Capitals
  Player(id: 67, name: "Axar Patel", team: "DC", batting: 82, bowling: 90),
  Player(id: 68, name: "KL Rahul", team: "DC", batting: 92, bowling: 0),
  Player(id: 69, name: "David Miller", team: "DC", batting: 87, bowling: 0),
  Player(id: 70, name: "Tristan Stubbs", team: "DC", batting: 88, bowling: 40),
  Player(id: 71, name: "Nitish Rana", team: "DC", batting: 84, bowling: 40),
  Player(id: 72, name: "Mitchell Starc", team: "DC", batting: 35, bowling: 91),
  Player(id: 73, name: "Kuldeep Yadav", team: "DC", batting: 25, bowling: 94),
  Player(id: 74, name: "T. Natarajan", team: "DC", batting: 15, bowling: 89),
  Player(id: 75, name: "Mukesh Kumar", team: "DC", batting: 15, bowling: 86),
  Player(id: 76, name: "Dushmantha Chameera", team: "DC", batting: 15, bowling: 85),
  Player(id: 77, name: "Pathum Nissanka", team: "DC", batting: 85, bowling: 0),

  // 🚜 GT - Gujarat Titans
  Player(id: 78, name: "Shubman Gill", team: "GT", batting: 95, bowling: 0),
  Player(id: 79, name: "Jos Buttler", team: "GT", batting: 93, bowling: 0),
  Player(id: 80, name: "Sai Sudharsan", team: "GT", batting: 89, bowling: 0),
  Player(id: 81, name: "Washington Sundar", team: "GT", batting: 78, bowling: 85),
  Player(id: 82, name: "Rashid Khan", team: "GT", batting: 72, bowling: 96),
  Player(id: 83, name: "Kagiso Rabada", team: "GT", batting: 20, bowling: 92),
  Player(id: 84, name: "Mohammed Siraj", team: "GT", batting: 25, bowling: 90),
  Player(id: 85, name: "Prasidh Krishna", team: "GT", batting: 10, bowling: 87),
  Player(id: 86, name: "Rahul Tewatia", team: "GT", batting: 80, bowling: 76),
  Player(id: 87, name: "Shahrukh Khan", team: "GT", batting: 82, bowling: 45),
  Player(id: 88, name: "Glenn Phillips", team: "GT", batting: 86, bowling: 50),

  // 🦅 LSG - Lucknow Super Giants
  Player(id: 89, name: "Rishabh Pant", team: "LSG", batting: 93, bowling: 0),
  Player(id: 90, name: "Nicholas Pooran", team: "LSG", batting: 94, bowling: 0),
  Player(id: 91, name: "Marcus Stoinis", team: "LSG", batting: 86, bowling: 80),
  Player(id: 92, name: "Aiden Markram", team: "LSG", batting: 87, bowling: 65),
  Player(id: 93, name: "Ayush Badoni", team: "LSG", batting: 83, bowling: 40),
  Player(id: 94, name: "Abdul Samad", team: "LSG", batting: 80, bowling: 35),
  Player(id: 95, name: "Mohammed Shami", team: "LSG", batting: 30, bowling: 94),
  Player(id: 96, name: "Mayank Yadav", team: "LSG", batting: 15, bowling: 91),
  Player(id: 97, name: "Avesh Khan", team: "LSG", batting: 20, bowling: 87),
  Player(id: 98, name: "Mohsin Khan", team: "LSG", batting: 15, bowling: 85),
  Player(id: 99, name: "Yash Thakur", team: "LSG", batting: 10, bowling: 84),

  // 🦁 PBKS - Punjab Kings
  Player(id: 100, name: "Shashank Singh", team: "PBKS", batting: 86, bowling: 0),
  Player(id: 101, name: "Prabhsimran Singh", team: "PBKS", batting: 84, bowling: 0),
  Player(id: 102, name: "Harpreet Brar", team: "PBKS", batting: 68, bowling: 86),
  Player(id: 103, name: "Arshdeep Singh", team: "PBKS", batting: 25, bowling: 92),
  Player(id: 104, name: "Marco Jansen", team: "PBKS", batting: 72, bowling: 88),
  Player(id: 105, name: "Yuzvendra Chahal", team: "PBKS", batting: 15, bowling: 91),
  Player(id: 106, name: "Ashutosh Sharma", team: "PBKS", batting: 82, bowling: 0),
  Player(id: 107, name: "Musheer Khan", team: "PBKS", batting: 75, bowling: 70),
  Player(id: 108, name: "Nathan Ellis", team: "PBKS", batting: 20, bowling: 86),
  Player(id: 109, name: "Xavier Bartlett", team: "PBKS", batting: 25, bowling: 85),
  Player(id: 110, name: "Pravin Dubey", team: "PBKS", batting: 60, bowling: 82),
];

// Helper to filter players by team
List<Player> getTeamPlayers(String teamName) {
  return players.where((p) => p.team == teamName).toList();
}