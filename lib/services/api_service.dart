import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/match_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.thesportsdb.com/api/v1/json/3';
  
  // Masalah API Gratis: Kadang mengembalikan data EPL (4328), kadang League 1 (4396).
  // Solusi: Kita ambil daftar tim dari KEDUA liga tersebut untuk cache logo.
  static const List<String> _leaguesToCache = ['4328', '4396']; 

  // Cache sederhana untuk menyimpan URL logo tim: Map<TeamID, LogoURL>
  static final Map<String, String> _teamLogosCache = {};
  
  // Status agar tidak fetch berulang kali
  static bool _isCacheLoaded = false;

  // Fungsi helper: Pastikan kita punya data logo tim dari kedua liga
  Future<void> _ensureTeamLogosLoaded() async {
    // Jika cache sudah terisi, tidak perlu ambil lagi
    if (_isCacheLoaded) return;

    try {
      // Loop untuk mengambil tim dari EPL dan League 1
      for (String leagueId in _leaguesToCache) {
        final url = Uri.parse('$_baseUrl/lookup_all_teams.php?id=$leagueId');
        final response = await http.get(url);

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final List<dynamic>? teams = data['teams'];

          if (teams != null) {
            for (var team in teams) {
              final String id = team['idTeam'];
              final String badge = team['strTeamBadge'] ?? '';
              if (id.isNotEmpty && badge.isNotEmpty) {
                _teamLogosCache[id] = badge;
              }
            }
          }
        }
      }
      _isCacheLoaded = true; // Tandai selesai
    } catch (e) {
      print("Warning: Gagal memuat logo tim: $e");
    }
  }

  // Helper untuk menyuntikkan logo dari cache ke dalam JSON match
  Map<String, dynamic> _injectLogos(Map<String, dynamic> matchJson) {
    String homeId = matchJson['idHomeTeam'] ?? '';
    String awayId = matchJson['idAwayTeam'] ?? '';

    // Jika API tidak memberikan badge, cari di cache kita
    if ((matchJson['strHomeTeamBadge'] == null || matchJson['strHomeTeamBadge'] == '') && 
        _teamLogosCache.containsKey(homeId)) {
      matchJson['strHomeTeamBadge'] = _teamLogosCache[homeId];
    }
    
    if ((matchJson['strAwayTeamBadge'] == null || matchJson['strAwayTeamBadge'] == '') && 
        _teamLogosCache.containsKey(awayId)) {
      matchJson['strAwayTeamBadge'] = _teamLogosCache[awayId];
    }

    return matchJson;
  }

  // 1. Fetch Past Matches
  Future<List<MatchModel>> getRecentMatches() async {
    await _ensureTeamLogosLoaded();

    // Kita tetap request ke 4328 (EPL), tapi API mungkin melempar data League 1
    final url = Uri.parse('$_baseUrl/eventspastleague.php?id=4328');
    
    try {
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> events = data['events'] ?? [];
        
        return events.map((e) {
          final eventWithLogo = _injectLogos(e);
          return MatchModel.fromJson(eventWithLogo);
        }).toList();
      } else {
        throw Exception('Gagal memuat data');
      }
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  // 2. Fetch Upcoming Matches
  Future<List<MatchModel>> getUpcomingMatches() async {
    await _ensureTeamLogosLoaded();

    final url = Uri.parse('$_baseUrl/eventsnextleague.php?id=4328');
    
    try {
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> events = data['events'] ?? [];
        
        return events.map((e) {
          final eventWithLogo = _injectLogos(e);
          return MatchModel.fromJson(eventWithLogo);
        }).toList();
      } else {
        throw Exception('Gagal memuat jadwal');
      }
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  // 3. Search Matches
  Future<List<MatchModel>> searchMatches(String query) async {
    final url = Uri.parse('$_baseUrl/searchevents.php?e=$query');
    await _ensureTeamLogosLoaded();

    try {
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> events = data['event'] ?? [];
        
        return events.map((e) {
           final eventWithLogo = _injectLogos(e);
           return MatchModel.fromJson(eventWithLogo);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Error pencarian: $e');
    }
  }
}