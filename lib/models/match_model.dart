// Salin dan ganti seluruh file lib/models/match_model.dart dengan ini

class MatchModel {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String stadium;
  final String date;
  final String league;
  // Tambahan
  final String homeLogoPath;
  final String awayLogoPath;

  MatchModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.stadium,
    required this.date,
    required this.league,
    // Tambahan
    required this.homeLogoPath,
    required this.awayLogoPath,
  });

  // Helper untuk memetakan nama tim ke path logo
  static String _getLogoPath(String teamName) {
    // Peta dari nama di JSON ke nama file di assets
    final Map<String, String> teamLogoMap = {
      'Liverpool': 'liverpool.png',
      'Barcelona': 'barcelona.png',
      'Real Sociedad': 'sociedad.png',
      'Manchester City': 'mancity.png',
      'Arsenal': 'arsenal.png',
      'Betis': 'betis.png',
      'Sevilla': 'sevilla.png',
      'Real Madrid': 'realmadrid.png',
    };

    // Mengambil nama file dari map, atau default jika tidak ada
    String fileName = teamLogoMap[teamName] ?? 'default.png'; // Sediakan default.png jika perlu
    
    // --- INI ADALAH PERUBAHANNYA ---
    return 'teams/$fileName'; // <-- Tambahkan 'teams/' di sini
  }

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    String homeTeamName = json['home_team'] ?? '';
    String awayTeamName = json['away_team'] ?? '';
    
    return MatchModel(
      id: json['id'] ?? '',
      homeTeam: homeTeamName,
      awayTeam: awayTeamName,
      homeScore: (json['home_score'] ?? 0) as int,
      awayScore: (json['away_score'] ?? 0) as int,
      stadium: json['stadium'] ?? '',
      date: json['date'] ?? '',
      league: json['league'] ?? '',
      // Logika baru untuk mendapatkan path logo
      homeLogoPath: _getLogoPath(homeTeamName),
      awayLogoPath: _getLogoPath(awayTeamName),
    );
  }
}