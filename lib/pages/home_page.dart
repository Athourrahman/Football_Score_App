import 'package:flutter/material.dart';
import '../models/match_model.dart';
import '../services/api_service.dart'; // Import Service
import '../widgets/match_card.dart';
import 'match_list_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  final VoidCallback? openProfile;
  const HomePage({Key? key, this.openProfile}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MatchModel> recentMatches = [];
  List<MatchModel> upcomingMatches = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      // Mengambil data secara paralel agar lebih cepat
      final results = await Future.wait([
        ApiService().getRecentMatches(),
        ApiService().getUpcomingMatches(),
      ]);

      setState(() {
        recentMatches = results[0];
        upcomingMatches = results[1];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(errorMessage, style: const TextStyle(color: Colors.white70)),
            TextButton(onPressed: _fetchData, child: const Text("Coba Lagi"))
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchData,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recent Results', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            
            // Highlight Match (Ambil yang pertama dari recent)
            if (recentMatches.isNotEmpty)
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: recentMatches[0])));
                },
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        '${recentMatches[0].league} • ${recentMatches[0].stadium}',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Home
                          Expanded(
                            child: Column(
                              children: [
                                Image.network(
                                  recentMatches[0].homeLogoUrl, 
                                  width: 60, height: 60,
                                  errorBuilder: (c,e,s) => const Icon(Icons.shield, size: 60, color: Colors.grey),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  recentMatches[0].homeTeam,
                                  style: Theme.of(context).textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          // Score
                          Text(
                            '${recentMatches[0].homeScore} - ${recentMatches[0].awayScore}',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                          ),
                          // Away
                          Expanded(
                            child: Column(
                              children: [
                                Image.network(
                                  recentMatches[0].awayLogoUrl, 
                                  width: 60, height: 60,
                                  errorBuilder: (c,e,s) => const Icon(Icons.shield, size: 60, color: Colors.grey),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  recentMatches[0].awayTeam,
                                  style: Theme.of(context).textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 18),
            
            // Recent List Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Latest Matches', style: Theme.of(context).textTheme.titleMedium),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchListPage(tabIndex: 0)));
                  },
                  child: const Text('See All'),
                )
              ],
            ),
            Column(
              children: recentMatches.take(3).map((m) => MatchCard(match: m, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
              })).toList(),
            ),

            const SizedBox(height: 12),
            
            // Upcoming List Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Upcoming', style: Theme.of(context).textTheme.titleMedium),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchListPage(tabIndex: 1)));
                  },
                  child: const Text('See All'),
                )
              ],
            ),
            Column(
              children: upcomingMatches.take(3).map((m) => MatchCard(match: m, showScore: false, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
              })).toList(),
            ),
          ],
        ),
      ),
    );
  }
}