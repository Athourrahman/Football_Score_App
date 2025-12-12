import 'package:flutter/material.dart';
import '../models/match_model.dart';
import '../services/api_service.dart';
import '../widgets/match_card.dart';
import 'detail_page.dart';

class MatchListPage extends StatefulWidget {
  final int tabIndex; 
  const MatchListPage({Key? key, this.tabIndex = 0}) : super(key: key);

  @override
  State<MatchListPage> createState() => _MatchListPageState();
}

class _MatchListPageState extends State<MatchListPage> with SingleTickerProviderStateMixin {
  late TabController _controller;
  
  // Data State
  List<MatchModel> matches = [];
  List<MatchModel> upcoming = [];
  bool isLoading = true;
  String errorMessage = '';

  // HAPUS SEMUA STATE SEARCH (isSearching, controller, dll) DARI SINI

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this, initialIndex: widget.tabIndex);
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() { isLoading = true; errorMessage = ''; });
    try {
      final results = await Future.wait([
        ApiService().getRecentMatches(),
        ApiService().getUpcomingMatches(),
      ]);
      setState(() {
        matches = results[0];
        upcoming = results[1];
        isLoading = false;
      });
    } catch (e) {
      setState(() { isLoading = false; errorMessage = e.toString(); });
    }
  }

  // HAPUS FUNGSI _performSearch DARI SINI

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'), // Judul statis saja
        automaticallyImplyLeading: false, // Hilangkan tombol back jika ada
        // HAPUS actions: [] (tombol search) DARI SINI
        bottom: TabBar(
          controller: _controller,
          tabs: const [
            Tab(text: 'Results'),
            Tab(text: 'Schedule'),
          ],
        ),
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator())
        : TabBarView(
            controller: _controller,
            children: [
              _buildMatchList(matches, true),
              _buildMatchList(upcoming, false),
            ],
          ),
    );
  }

  // HAPUS WIDGET _buildSearchResults DARI SINI

  Widget _buildMatchList(List<MatchModel> data, bool showScore) {
    if (errorMessage.isNotEmpty) return Center(child: Text(errorMessage));
    if (data.isEmpty) return const Center(child: Text("Tidak ada data"));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      itemBuilder: (context, i) {
        return MatchCard(match: data[i], showScore: showScore, onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: data[i])));
        });
      },
    );
  }
}