import 'package:flutter/material.dart';
import 'package:reel/presentation/splash/View/splash_view.dart';
import 'package:reel/widgets/navbar_widget.dart';
import 'package:reel/presentation/home/View/home_view.dart';
import 'package:reel/presentation/reels/View/reels_view.dart';
import 'package:reel/presentation/search/View/search_view.dart';
import 'package:reel/presentation/profile/View/profile_view.dart';

class AppRoutes {
  static const String splash = '/';
  static const String main = '/main';
  static const String home = '/home';
  static const String reels = '/reels';
  static const String search = '/search';
  static const String profile = '/profile';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashView(),
          settings: settings,
        );
      case main:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, __, ___) => const NavBarWidget(),
          transitionsBuilder: (_, a, __, child) =>
              FadeTransition(opacity: a, child: child),
          transitionDuration: const Duration(milliseconds: 500),
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeView(),
          settings: settings,
        );
      case reels:
        return MaterialPageRoute(
          builder: (_) => const ReelsView(),
          settings: settings,
        );
      case search:
        return MaterialPageRoute(
          builder: (_) => const SearchView(),
          settings: settings,
        );
      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
