import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reel/widgets/reel_item.dart';

import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/widgets/navbar_widget.dart';
import 'package:reel/presentation/reels/ViewModel/reels_viewmodel.dart';

class ReelsView extends StatefulWidget {
  const ReelsView({super.key});

  @override
  State<ReelsView> createState() => _ReelsViewState();
}

class _ReelsViewState extends State<ReelsView> with WidgetsBindingObserver {
  static const _reelsTabIndex = 1;

  late final PageController _pageController;
  NavViewModel? _navVm;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<ReelsViewModel>();
      if (vm.status == ReelsStatus.idle) vm.fetchReels();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _navVm?.removeListener(_onTabChanged);
    _navVm = context.read<NavViewModel>();
    _navVm?.addListener(_onTabChanged);
    
    // Set initial tab active state
    final vm = context.read<ReelsViewModel>();
    vm.setTabActive(_navVm?.currentIndex == _reelsTabIndex);
  }

  void _onTabChanged() {
    if (!mounted) return;
    final vm = context.read<ReelsViewModel>();
    vm.setTabActive(_navVm?.currentIndex == _reelsTabIndex);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final vm = context.read<ReelsViewModel>();
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        vm.pauseCurrentVideo();
      case AppLifecycleState.resumed:
        if (_navVm?.currentIndex == _reelsTabIndex) {
          vm.playCurrentVideo();
        }
    }
  }

  @override
  void dispose() {
    _navVm?.removeListener(_onTabChanged);
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppTheme.transparent,
        elevation: 0,
        title: Text('Reels', style: AppTextStyle.headlineBold),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined,
                color: AppTheme.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Builder(
        builder: (context) {
          final status = context.select((ReelsViewModel vm) => vm.status);
          final error = context.select((ReelsViewModel vm) => vm.error);
          final length = context.select((ReelsViewModel vm) => vm.reels.length);

          if (status == ReelsStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppTheme.textPrimary,
                strokeWidth: 1.5,
              ),
            );
          }
          if (status == ReelsStatus.error) {
            return Center(child: Text(error, style: AppTextStyle.muted));
          }
          if (length == 0) {
            return Center(
              child: Text('No reels yet', style: AppTextStyle.muted),
            );
          }
          return PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: length,
            onPageChanged: context.read<ReelsViewModel>().onPageChanged,
            itemBuilder: (_, i) => ReelItem(index: i),
          );
        },
      ),
    );
  }
}
