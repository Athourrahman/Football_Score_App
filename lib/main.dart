// Salin dan ganti seluruh file ini
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/match_list_page.dart';

void main() {
  runApp(const FootballApp());
}

class FootballApp extends StatefulWidget {
  const FootballApp({Key? key}) : super(key: key);

  @override
  State<FootballApp> createState() => _FootballAppState();
}

class _FootballAppState extends State<FootballApp> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const MatchListPage(),
    // placeholder profile
    const Center(child: Text('Profile (placeholder)', style: TextStyle(color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Score App',
      theme: AppTheme.darkTheme,
      home: Scaffold(
        appBar: AppBar(
          
          // --- MODIFIKASI BLOK INI ---
          title: Row(
            children: [
              // Pastikan Anda punya 'app_logo.png' di folder 'assets/'
              Image.asset(
                'app_logo.png', 
                width: 30, // Sesuaikan ukuran logo Anda
                height: 30,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback jika logo gagal dimuat (seperti error Anda sebelumnya)
                  return const Icon(Icons.sports_soccer, size: 30); 
                },
              ), 
              const SizedBox(width: 10),
              const Text('Football Score'),
            ],
          ),
          // --- AKHIR MODIFIKASI ---

          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            const SizedBox(width: 8),
            const CircleAvatar(child: Icon(Icons.person)),
            const SizedBox(width: 10),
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
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}