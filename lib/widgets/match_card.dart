import 'package:flutter/material.dart';
import '../models/match_model.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;
  final VoidCallback? onTap;
  final bool showScore;

  const MatchCard({
    Key? key,
    required this.match,
    this.onTap,
    this.showScore = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(match.league, style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 8), // Sedikit lebih banyak spasi
                    
                    // --- Widget yang diubah ---
                    Row(
                      children: [
                        Image.asset(match.homeLogoPath, width: 20, height: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            match.homeTeam,
                            style: Theme.of(context).textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Image.asset(match.awayLogoPath, width: 20, height: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            match.awayTeam,
                            style: Theme.of(context).textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    // --- Akhir widget yang diubah ---
                    
                    const SizedBox(height: 8), // Sedikit lebih banyak spasi
                    Text('${match.stadium} • ${match.date}', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              if (showScore)
                Expanded(
                  flex: 1,
                  child: Text(
                    '${match.homeScore}  -  ${match.awayScore}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}