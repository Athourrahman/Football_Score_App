import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/match_model.dart';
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
  List<MatchModel> live = [];
  List<MatchModel> upcoming = [];

  @override
  void initState() {
    super.initState();
    loadJson();
  }

  Future<void> loadJson() async {
    final s = await rootBundle.loadString('assets/matches.json');
    final j = json.decode(s);
    setState(() {
      live = List.from(j['live_matches'] ?? []).map((e) => MatchModel.fromJson(e)).toList();
      upcoming = List.from(j['upcoming_matches'] ?? []).map((e) => MatchModel.fromJson(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Live Score', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          // highlight first live match like reference
          if (live.isNotEmpty)
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: live[0])));
              },
              child: Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.all(12),
                // --- Widget yang diubah ---
                child: Column(
                  children: [
                    Text(
                      '${live[0].league} • ${live[0].stadium}',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Home Team
                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(live[0].homeLogoPath, width: 60, height: 60),
                              const SizedBox(height: 8),
                              Text(
                                live[0].homeTeam,
                                style: Theme.of(context).textTheme.titleMedium,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // Score
                        Expanded(
                          flex: 2,
                          child: Text(
                            '${live[0].homeScore} - ${live[0].awayScore}',
                            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        // Away Team
                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(live[0].awayLogoPath, width: 60, height: 60),
                              const SizedBox(height: 8),
                              Text(
                                live[0].awayTeam,
                                style: Theme.of(context).textTheme.titleMedium,
                                textAlign: TextAlign.center,
                                maxLines: 2,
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
                // --- Akhir widget yang diubah ---
              ),
            ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Live Match', style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => MatchListPage(tabIndex: 0)));
                },
                child: const Text('See All'),
              )
            ],
          ),
          Column(
            children: live.map((m) => MatchCard(match: m, onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
            })).toList(),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Upcoming Match', style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => MatchListPage(tabIndex: 1)));
                },
                child: const Text('See All'),
              )
            ],
          ),
          Column(
            children: upcoming.map((m) => MatchCard(match: m, showScore: false, onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
            })).toList(),
          ),
        ],
      ),
    );
  }
}