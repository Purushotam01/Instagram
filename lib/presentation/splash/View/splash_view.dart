import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/home/ViewModel/home_viewmodel.dart';
import 'package:reel/presentation/reels/ViewModel/reels_viewmodel.dart';
import 'package:reel/core/routes/app_routes.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scale = Tween(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.read<HomeViewModel>().fetchFeed();
    context.read<ReelsViewModel>().fetchReels();
    Navigator.of(context).pushReplacementNamed(AppRoutes.main);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppTheme.storyGradient,
            ),
          ),
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.camera_alt_rounded,
                      color: AppTheme.textPrimary,
                      size: context.responsiveImageSize(baseSize: 72),
                    ),
                    context.verticalSizedBox(baseSize: 12),
                    Text(
                      'Instagram',
                      style: AppTextStyle.logoLarge,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: context.responsiveSize(baseSize: 48),
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                children: [
                  Text(
                    'from',
                    style: AppTextStyle.metaLabel,
                  ),
                  context.verticalSizedBox(baseSize: 4),
                  Text(
                    'Meta',
                    style: AppTextStyle.buttonPrimary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
