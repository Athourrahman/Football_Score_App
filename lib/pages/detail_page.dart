import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/match_model.dart';

class DetailPage extends StatefulWidget {
  final MatchModel match;
  const DetailPage({Key? key, required this.match}) : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late MatchModel _matchData;
  bool _isLoadingDetails = true;

  @override
  void initState() {
    super.initState();
    _matchData = widget.match;
    _fetchFullMatchDetails();
  }

  Future<void> _fetchFullMatchDetails() async {
    try {
      final String url = 'https://www.thesportsdb.com/api/v1/json/3/lookupevent.php?id=${widget.match.id}';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic>? events = data['events'];

        if (events != null && events.isNotEmpty) {
          final eventData = events[0];
          
          // Validasi ID: Pastikan ID sama untuk menghindari data sample API key '3'
          if (eventData['idEvent'] == widget.match.id) {
            setState(() {
              _matchData = MatchModel.fromJson(eventData);
              _isLoadingDetails = false;
            });
          } else {
            debugPrint("API returned sample data (Mismatch ID). Keeping initial data.");
            setState(() {
              _isLoadingDetails = false;
            });
          }
        } else {
           setState(() {
             _isLoadingDetails = false;
           });
        }
      }
    } catch (e) {
      debugPrint("Error fetching details: $e");
      setState(() {
        _isLoadingDetails = false;
      });
    }
  }

  // Helper: Ubah parameter menjadi String? (nullable) agar tidak error jika null
  Widget _buildBigLogo(String? url) {
    if (url == null || url.isEmpty) {
       return const Icon(Icons.shield, size: 80, color: Colors.grey);
    }
    return Image.network(
      url,
      width: 80,
      height: 80,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.shield, size: 80, color: Colors.grey);
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const SizedBox(
            width: 80, height: 80, child: Center(child: CircularProgressIndicator()));
      },
    );
  }

  // Helper: Ubah parameter menjadi String? (nullable)
  Widget _buildListFromText(String? text, {bool isRightAlign = false}) {
    // Cek null secara eksplisit
    if (text == null || text.isEmpty || text == "null") return const SizedBox.shrink();
    
    List<String> items = text.split(';').where((s) => s.trim().isNotEmpty).toList();
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: isRightAlign ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            item.trim(),
            style: const TextStyle(fontSize: 13, color: Colors.white70),
            textAlign: isRightAlign ? TextAlign.right : TextAlign.left,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPositionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper: Ubah parameter value menjadi String? (nullable)
  Widget _buildInfoBadge(String label, String? value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        // Gunakan nilai default '-' jika value null
        Text(value ?? '-', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final match = _matchData;

    // Pastikan kita mengakses field dengan aman (menggunakan ?? untuk string)
    final homeTeam = match.homeTeam;
    final awayTeam = match.awayTeam;
    final status = match.status;
    final eventTime = match.eventTime;
    final sport = match.sport;

    return Scaffold(
      appBar: AppBar(
        title: Text('$homeTeam vs $awayTeam'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(match.league, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text('${match.stadium} • ${match.date}', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 20),

                  // Score Board
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            _buildBigLogo(match.homeLogoUrl),
                            const SizedBox(height: 12),
                            Text(homeTeam, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          '${match.homeScore} - ${match.awayScore}',
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            _buildBigLogo(match.awayLogoUrl),
                            const SizedBox(height: 12),
                            Text(awayTeam, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Info Section (Status, Time, Progress)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildInfoBadge("STATUS", status),
                        _buildInfoBadge("TIME", (eventTime.isEmpty) ? "-" : eventTime),
                        if (sport.isNotEmpty) _buildInfoBadge("SPORT", sport),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 8),

                  // Goalscorers
                  if (_isLoadingDetails)
                    const Center(child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white54))
                  else if (match.homeGoalDetails.isNotEmpty || match.awayGoalDetails.isNotEmpty)
                    Column(
                      children: [
                        const Text("GOALS", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildListFromText(match.homeGoalDetails, isRightAlign: true)),
                            const SizedBox(width: 20),
                            const Icon(Icons.sports_soccer, size: 16, color: Colors.white54),
                            const SizedBox(width: 20),
                            Expanded(child: _buildListFromText(match.awayGoalDetails, isRightAlign: false)),
                          ],
                        ),
                      ],
                    )
                  else
                     const Text("No goal details available", style: TextStyle(color: Colors.white38, fontSize: 12)),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            Align(alignment: Alignment.centerLeft, child: Text('Lineups', style: Theme.of(context).textTheme.titleMedium)),
            const SizedBox(height: 12),

            if (_isLoadingDetails)
              const Center(child: CircularProgressIndicator())
            else if (match.homeLineupGK.isNotEmpty || match.awayLineupGK.isNotEmpty) 
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(homeTeam, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          const Divider(color: Colors.white24),
                          _buildPositionTitle("GOALKEEPER"), _buildListFromText(match.homeLineupGK),
                          _buildPositionTitle("DEFENDERS"), _buildListFromText(match.homeLineupDef),
                          _buildPositionTitle("MIDFIELDERS"), _buildListFromText(match.homeLineupMid),
                          _buildPositionTitle("FORWARDS"), _buildListFromText(match.homeLineupFwd),
                          _buildPositionTitle("SUBSTITUTES"), _buildListFromText(match.homeLineupSub),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(awayTeam, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          const Divider(color: Colors.white24),
                          _buildPositionTitle("GOALKEEPER"), _buildListFromText(match.awayLineupGK, isRightAlign: true),
                          _buildPositionTitle("DEFENDERS"), _buildListFromText(match.awayLineupDef, isRightAlign: true),
                          _buildPositionTitle("MIDFIELDERS"), _buildListFromText(match.awayLineupMid, isRightAlign: true),
                          _buildPositionTitle("FORWARDS"), _buildListFromText(match.awayLineupFwd, isRightAlign: true),
                          _buildPositionTitle("SUBSTITUTES"), _buildListFromText(match.awayLineupSub, isRightAlign: true),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            else 
              Container(
                 width: double.infinity,
                 padding: const EdgeInsets.all(16),
                 decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(12)),
                 child: const Center(child: Text("Lineup info not available yet from API", style: TextStyle(color: Colors.white54))),
              ),
              
            const SizedBox(height: 20),
            // Info Update
            Text("Last Updated: ${match.updated}", style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}