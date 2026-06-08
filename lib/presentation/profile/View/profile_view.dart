import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/profile/ViewModel/profile_viewmodel.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          vm.username,
          style: AppTextStyle.headlineBold,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () {},
          ),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverToBoxAdapter(child: _ProfileHeader(vm: vm)),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(vm: vm),
          ),
        ],
        body: _GridContent(vm: vm),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final ProfileViewModel vm;
  const _ProfileHeader({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.responsiveEdgeInsets(baseSize: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.accent,
                      AppTheme.primary,
                      AppTheme.gradientOrange,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: AppTheme.background,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: context.responsiveRadius(baseSize: 40),
                    backgroundImage: CachedNetworkImageProvider(vm.avatarUrl),
                  ),
                ),
              ),
              context.horizontalSizedBox(baseSize: 24),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _Stat(label: 'Posts', value: vm.postsCount),
                    _Stat(label: 'Followers', value: vm.followersCount),
                    _Stat(label: 'Following', value: vm.followingCount),
                  ],
                ),
              ),
            ],
          ),
          context.verticalSizedBox(baseSize: 12),
          Text(
            vm.name,
            style: AppTextStyle.titleSemiBold,
          ),
          context.verticalSizedBox(baseSize: 4),
          Text(
            vm.bio,
            style: AppTextStyle.body,
          ),
          context.verticalSizedBox(baseSize: 16),
          Row(
            children: [
              Expanded(
                child: _OutlineButton(label: 'Edit profile', onTap: () {}),
              ),
              context.horizontalSizedBox(baseSize: 8),
              Expanded(
                child: _OutlineButton(label: 'Share profile', onTap: () {}),
              ),
              context.horizontalSizedBox(baseSize: 8),
              _OutlineButton(
                label: '',
                icon: Icons.person_add_alt_outlined,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final int value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$value',
          style: AppTextStyle.titleSemiBold,
        ),
        Text(label, style: AppTextStyle.statLabel),
      ],
    );
  }
}

class _OutlineButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  const _OutlineButton({required this.label, this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: context.responsiveSize(baseSize: 7),
          horizontal: icon != null ? context.responsiveSize(baseSize: 12) : 0,
        ),
        decoration: BoxDecoration(
          color: AppTheme.divider,
          borderRadius: BorderRadius.circular(
            context.responsiveRadius(baseSize: 8),
          ),
        ),
        child: icon != null
            ? Icon(
                icon,
                color: AppTheme.textPrimary,
                size: context.responsiveImageSize(baseSize: 18),
              )
            : Center(
                child: Text(
                  label,
                  style: AppTextStyle.labelSemiBold,
                ),
              ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final ProfileViewModel vm;
  const _TabBarDelegate({required this.vm});

  @override
  double get minExtent => 44;
  @override
  double get maxExtent => 44;
  @override
  bool shouldRebuild(_) => true;

  @override
  Widget build(BuildContext ctx, double shrink, bool overlaps) {
    return Container(
      color: AppTheme.background,
      child: Row(
        children: [
          _Tab(icon: Icons.grid_on, index: 0, vm: vm),
          _Tab(icon: Icons.video_library_outlined, index: 1, vm: vm),
          _Tab(icon: Icons.person_pin_outlined, index: 2, vm: vm),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final IconData icon;
  final int index;
  final ProfileViewModel vm;
  const _Tab({required this.icon, required this.index, required this.vm});

  @override
  Widget build(BuildContext context) {
    final selected = vm.selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => vm.selectTab(index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? AppTheme.textPrimary : AppTheme.transparent,
                width: 1,
              ),
            ),
          ),
          child: Icon(
            icon,
            color: selected ? AppTheme.textPrimary : AppTheme.textSecondary,
            size: context.responsiveImageSize(baseSize: 24),
          ),
        ),
      ),
    );
  }
}

class _GridContent extends StatelessWidget {
  final ProfileViewModel vm;
  const _GridContent({required this.vm});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      cacheExtent: 1000,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 1.5,
        crossAxisSpacing: 1.5,
      ),
      itemCount: vm.gridImages.length,
      itemBuilder: (_, i) => CachedNetworkImage(
        imageUrl: vm.gridImages[i],
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(color: AppTheme.divider),
      ),
    );
  }
}
