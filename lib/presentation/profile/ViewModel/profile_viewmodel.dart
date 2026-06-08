import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  final String username = 'i_purushotam';
  final String name = 'Purushotam';
  final String bio = '📸 Photographer | ✈️ Traveler\n🌍 One frame at a time';
  final String avatarUrl = 'https://i.pravatar.cc/300?img=20';
  final int postsCount = 42;
  final int followersCount = 1284;
  final int followingCount = 11;

  final List<String> gridImages = List.generate(
    18,
    (i) => 'https://picsum.photos/seed/profile$i/300/300',
  );

  int _tab = 0;
  int get selectedTab => _tab;

  void selectTab(int t) {
    _tab = t;
    notifyListeners();
  }
}
