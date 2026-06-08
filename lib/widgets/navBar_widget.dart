import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/presentation/home/View/home_view.dart';
import 'package:reel/presentation/reels/View/reels_view.dart';
import 'package:reel/presentation/search/View/search_view.dart';
import 'package:reel/presentation/profile/View/profile_view.dart';

class NavViewModel extends ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }
}

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key});

  static const _screens = <Widget>[
    HomeView(),
    ReelsView(),
    SearchView(),
    ProfileView(),
  ];

  static const _items = [
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.slow_motion_video_rounded, label: 'Reels'),
    (icon: Icons.search_rounded, label: 'Search'),
    (icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavViewModel>();
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: IndexedStack(index: nav.currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.divider, width: 0.5)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 56,
            child: Row(
              children: List.generate(_items.length, (i) {
                final item = _items[i];
                final selected = nav.currentIndex == i;
                final color =
                    selected ? AppTheme.textPrimary : AppTheme.textSecondary;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.read<NavViewModel>().setIndex(i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, color: color, size: 24),
                        const SizedBox(height: 3),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: color,
                            fontSize: 10,
                            fontWeight:
                                selected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
