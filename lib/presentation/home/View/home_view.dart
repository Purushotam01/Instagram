import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reel/widgets/post_card.dart';
import 'package:reel/widgets/story_bar.dart';

import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/home/ViewModel/home_viewmodel.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<HomeViewModel>();
      if (vm.status == HomeStatus.idle) vm.fetchFeed();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'Instagram',
          style: AppTextStyle.logoMedium,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border_rounded),
            onPressed: () {},
          ),
          IconButton(icon: const Icon(Icons.send_outlined), onPressed: () {}),
        ],
      ),
      body: Consumer<HomeViewModel>(
        builder: (_, vm, __) {
          if (vm.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppTheme.textPrimary,
                strokeWidth: 1.5,
              ),
            );
          }
          if (vm.status == HomeStatus.error) {
            return Center(
              child: Text(
                vm.error,
                style: AppTextStyle.muted,
              ),
            );
          }
          return RefreshIndicator(
            color: AppTheme.textPrimary,
            backgroundColor: AppTheme.divider,
            onRefresh: vm.fetchFeed,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: StoryBar(stories: vm.stories)),
                const SliverToBoxAdapter(
                  child: Divider(color: AppTheme.divider, height: 1),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => PostCard(
                      post: vm.posts[i],
                      onLike: () => vm.toggleLike(i),
                      onSave: () => vm.toggleSave(i),
                    ),
                    childCount: vm.posts.length,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
