import 'package:flutter/material.dart';
import 'wishlist_page.dart';
import 'monster_list_page.dart';
import 'hunter_notes_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = const [
    MonsterListPage(),
    WishlistPage(),
    HunterNotesPage(),
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list),
            label: 'Monsters',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_outlined),
            label: 'Wishlist',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            label: 'Notes',
          ),
        ],
      ),
    );
  }
}
