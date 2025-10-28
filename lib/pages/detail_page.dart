import 'package:flutter/material.dart';
import '../models/match_model.dart';

class DetailPage extends StatelessWidget {
  final MatchModel match;
  const DetailPage({Key? key, required this.match}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${match.homeTeam} vs ${match.awayTeam}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              // --- Widget yang diubah ---
              child: Column(
                children: [
                  Text(match.league, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text('${match.stadium} • ${match.date}', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16), // Spasi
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
                            Image.asset(match.homeLogoPath, width: 70, height: 70), // Logo lebih besar
                            const SizedBox(height: 8),
                            Text(
                              match.homeTeam,
                              style: Theme.of(context).textTheme.titleLarge, // Teks lebih besar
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
                          '${match.homeScore} - ${match.awayScore}',
                          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold), // Skor lebih besar
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // Away Team
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(match.awayLogoPath, width: 70, height: 70), // Logo lebih besar
                            const SizedBox(height: 8),
                            Text(
                              match.awayTeam,
                              style: Theme.of(context).textTheme.titleLarge, // Teks lebih besar
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8), 
                ],
              ),
              // --- Akhir widget yang diubah ---
            ),
            const SizedBox(height: 18),
            Align(alignment: Alignment.centerLeft, child: Text('Match Summary', style: Theme.of(context).textTheme.titleMedium)),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  'This is a dummy match summary for ${match.homeTeam} vs ${match.awayTeam}. You can extend this section with events (goals, cards, substitutions) stored in the JSON data for more details.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}