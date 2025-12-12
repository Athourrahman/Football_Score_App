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

  // Helper widget untuk gambar network dengan fallback yang aman
  Widget _buildTeamLogo(String url) {
    // Jika URL mengandung ID '0' atau kosong, tampilkan icon default langsung
    if (url.contains('/0.png') || url.isEmpty) {
      return const Icon(Icons.shield, color: Colors.grey, size: 25);
    }

    return Image.network(
      url,
      width: 25,
      height: 25,
      // Error builder: jika gambar gagal dimuat (misal 404), tampilkan icon
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.shield, color: Colors.grey, size: 25);
      },
      // Loading builder: tampilkan loading kecil saat gambar sedang diambil
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const SizedBox(
          width: 25, 
          height: 25, 
          child: Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white30)
          )
        );
      },
    );
  }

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
                    const SizedBox(height: 8),
                    
                    // Baris Tim Home
                    Row(
                      children: [
                        _buildTeamLogo(match.homeLogoUrl), // Menggunakan URL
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
                    
                    // Baris Tim Away
                    Row(
                      children: [
                        _buildTeamLogo(match.awayLogoUrl), // Menggunakan URL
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
                    
                    const SizedBox(height: 8),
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