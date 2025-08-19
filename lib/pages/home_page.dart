import 'package:flutter/material.dart';

import 'discover_page.dart';
import 'favorites_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: IndexedStack(index: _currentIndex, children: const [DiscoverPage(), FavoritesPage()]),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -5))],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _onDestinationSelected,
          backgroundColor: Theme.of(context).colorScheme.surface,
          indicatorColor: Colors.brown.withOpacity(0.2),
          height: 80,
          destinations: [
            NavigationDestination(
              icon: Icon(
                _currentIndex == 0 ? Icons.coffee : Icons.coffee_outlined,
                color: _currentIndex == 0 ? Colors.brown : Colors.grey,
              ),
              label: 'Discover',
            ),
            NavigationDestination(
              icon: Icon(
                _currentIndex == 1 ? Icons.favorite : Icons.favorite_border,
                color: _currentIndex == 1 ? Colors.brown : Colors.grey,
              ),
              label: 'Favorites',
            ),
          ],
        ),
      ),
    );
  }

  void _onDestinationSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
    _animationController.reset();
    _animationController.forward();
  }
}
