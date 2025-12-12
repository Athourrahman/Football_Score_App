class MatchModel {
  final String id;
  final String idLiveScore; // Baru
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String stadium;
  final String date;
  final String league;
  final String sport; // Baru
  
  // Status & Waktu
  final String status; // Baru (ex: P3, FT)
  final String progress; // Baru
  final String eventTime; // Baru (ex: 12:00)
  final String updated; // Baru

  // URL Gambar
  final String homeLogoUrl;
  final String awayLogoUrl;
  final String? thumbUrl;
  
  // Detail Tambahan (Lineup & Goals)
  final String homeGoalDetails;
  final String awayGoalDetails;
  final String homeLineupGK;
  final String homeLineupDef;
  final String homeLineupMid;
  final String homeLineupFwd;
  final String homeLineupSub;
  final String awayLineupGK;
  final String awayLineupDef;
  final String awayLineupMid;
  final String awayLineupFwd;
  final String awayLineupSub;

  MatchModel({
    required this.id,
    required this.idLiveScore,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.stadium,
    required this.date,
    required this.league,
    required this.sport,
    required this.status,
    required this.progress,
    required this.eventTime,
    required this.updated,
    required this.homeLogoUrl,
    required this.awayLogoUrl,
    this.thumbUrl,
    required this.homeGoalDetails,
    required this.awayGoalDetails,
    required this.homeLineupGK,
    required this.homeLineupDef,
    required this.homeLineupMid,
    required this.homeLineupFwd,
    required this.homeLineupSub,
    required this.awayLineupGK,
    required this.awayLineupDef,
    required this.awayLineupMid,
    required this.awayLineupFwd,
    required this.awayLineupSub,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    // Helper IDs
    String homeId = json['idHomeTeam'] ?? '0';
    String awayId = json['idAwayTeam'] ?? '0';
    if (homeId.isEmpty) homeId = '0';
    if (awayId.isEmpty) awayId = '0';

    // Prioritas URL Logo dari API key 'strHomeTeamBadge'
    String homeBadge = json['strHomeTeamBadge'] ?? '';
    if (homeBadge.isEmpty) {
      homeBadge = 'https://www.thesportsdb.com/images/media/team/badge/$homeId.png';
    }

    String awayBadge = json['strAwayTeamBadge'] ?? '';
    if (awayBadge.isEmpty) {
      awayBadge = 'https://www.thesportsdb.com/images/media/team/badge/$awayId.png';
    }

    return MatchModel(
      id: json['idEvent'] ?? '',
      idLiveScore: json['idLiveScore'] ?? '',
      homeTeam: json['strHomeTeam'] ?? 'Unknown Home',
      awayTeam: json['strAwayTeam'] ?? 'Unknown Away',
      homeScore: int.tryParse(json['intHomeScore'] ?? '0') ?? 0,
      awayScore: int.tryParse(json['intAwayScore'] ?? '0') ?? 0,
      stadium: json['strVenue'] ?? 'Unknown Stadium',
      date: json['dateEvent'] ?? '',
      league: json['strLeague'] ?? 'Unknown League',
      sport: json['strSport'] ?? 'Soccer', // Default Soccer
      
      // Field Baru sesuai JSON contoh
      status: json['strStatus'] ?? 'NP', // NP = Not Played/Not Started
      progress: json['strProgress'] ?? '',
      eventTime: json['strEventTime'] ?? '',
      updated: json['updated'] ?? '',

      homeLogoUrl: homeBadge,
      awayLogoUrl: awayBadge,
      thumbUrl: json['strThumb'],
      
      // Detail Lineup & Goal
      homeGoalDetails: json['strHomeGoalDetails'] ?? '',
      awayGoalDetails: json['strAwayGoalDetails'] ?? '',
      homeLineupGK: json['strHomeLineupGoalkeeper'] ?? '',
      homeLineupDef: json['strHomeLineupDefense'] ?? '',
      homeLineupMid: json['strHomeLineupMidfield'] ?? '',
      homeLineupFwd: json['strHomeLineupForward'] ?? '',
      homeLineupSub: json['strHomeLineupSubstitutes'] ?? '',
      awayLineupGK: json['strAwayLineupGoalkeeper'] ?? '',
      awayLineupDef: json['strAwayLineupDefense'] ?? '',
      awayLineupMid: json['strAwayLineupMidfield'] ?? '',
      awayLineupFwd: json['strAwayLineupForward'] ?? '',
      awayLineupSub: json['strAwayLineupSubstitutes'] ?? '',
    );
  }
}