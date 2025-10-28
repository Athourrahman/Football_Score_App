import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/match_model.dart';
import '../widgets/match_card.dart';
import 'detail_page.dart';

class MatchListPage extends StatefulWidget {
  final int tabIndex; // 0 = Match (live), 1 = Schedule (upcoming)
  const MatchListPage({Key? key, this.tabIndex = 0}) : super(key: key);

  @override
  State<MatchListPage> createState() => _MatchListPageState();
}

class _MatchListPageState extends State<MatchListPage> with SingleTickerProviderStateMixin {
  List<MatchModel> live = [];
  List<MatchModel> upcoming = [];
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    loadJson();
    _controller = TabController(length: 2, vsync: this, initialIndex: widget.tabIndex);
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        bottom: TabBar(
          controller: _controller,
          tabs: const [
            Tab(text: 'Match'),
            Tab(text: 'Schedule'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          // Live matches
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: live.length,
            itemBuilder: (context, i) {
              final m = live[i];
              return MatchCard(match: m, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
              });
            },
          ),
          // Upcoming
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: upcoming.length,
            itemBuilder: (context, i) {
              final m = upcoming[i];
              return MatchCard(match: m, showScore: false, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(match: m)));
              });
            },
          ),
        ],
      ),
    );
  }
}
