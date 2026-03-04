import 'package:flutter/material.dart';
import 'package:flutter101/src/app/app_keys.dart';
import 'package:flutter101/src/ui/pages/discover_page.dart';
import 'package:flutter101/src/ui/pages/matches_page.dart';
import 'package:flutter101/src/ui/pages/profile_page.dart';
import 'package:flutter101/src/ui/pages/teach_path_page.dart';

class SparkHomePage extends StatefulWidget {
  const SparkHomePage({super.key});

  @override
  State<SparkHomePage> createState() => _SparkHomePageState();
}

class _SparkHomePageState extends State<SparkHomePage> {
  int _index = 0;

  static const _titles = <String>[
    'SparkSwipe Discover',
    'SparkSwipe Matches',
    'SparkSwipe Profile',
    'Teach Path',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          const DiscoverPage(),
          const MatchesPage(),
          const ProfilePage(),
          TeachPathPage(onJumpToTab: _jumpToTab),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const <NavigationDestination>[
          NavigationDestination(
            key: AppKeys.discoverTab,
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            key: AppKeys.matchesTab,
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Matches',
          ),
          NavigationDestination(
            key: AppKeys.profileTab,
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            key: AppKeys.teachTab,
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Teach',
          ),
        ],
      ),
    );
  }

  void _jumpToTab(int tab) {
    if (tab < 0 || tab > 3) {
      return;
    }
    setState(() => _index = tab);
  }
}
