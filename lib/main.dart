import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/match_list_page.dart';
import 'pages/search_page.dart'; // <-- JANGAN LUPA IMPORT INI

void main() {
  runApp(const FootballApp());
}

// 1. FootballApp sekarang HANYA mengatur MaterialApp
class FootballApp extends StatelessWidget {
  const FootballApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Score App',
      theme: AppTheme.darkTheme,
      // Home diarahkan ke widget terpisah (MainScreen)
      // agar MainScreen mendapat context di bawah MaterialApp
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 2. MainScreen berisi logika UI Utama (Scaffold, AppBar, BottomNav)
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const MatchListPage(),
    // placeholder profile
    const Center(child: Text('Profile (placeholder)', style: TextStyle(color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // Logo Aplikasi
            Image.asset(
              'assets/app_logo.png', 
              width: 30,
              height: 30,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.sports_soccer, size: 30); 
              },
            ), 
            const SizedBox(width: 10),
            const Text('Football Score'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Navigasi sekarang BERHASIL karena context ini milik MainScreen
              // yang berada DI BAWAH MaterialApp (Navigator).
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage()));
            },
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: 'Matches'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}