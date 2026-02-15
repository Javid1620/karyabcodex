import 'package:flutter/material.dart';

import 'favourites_screen.dart';
import 'jobs_screen.dart';
import 'profile_screen.dart';

class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    const pages = [JobsScreen(), FavouritesScreen(), ProfileScreen()];

    return Scaffold(
      appBar: AppBar(title: const Text('Karyab')),
      body: pages[_currentTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: (value) => setState(() => _currentTab = value),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Jobs'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Favourites'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
