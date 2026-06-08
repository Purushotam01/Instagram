import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/format_utils.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/reels/ViewModel/reels_viewmodel.dart';

class ReelActionsSidebar extends StatelessWidget {
  final int index;
  const ReelActionsSidebar({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ReelsViewModel>();
    final reel = vm.reels[index];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SidebarButton(
          icon: reel.isLiked ? Icons.favorite : Icons.favorite_border,
          color: reel.isLiked ? AppTheme.primary : AppTheme.textPrimary,
          label: FormatUtils.compactCount(reel.likes),
          onTap: () => vm.toggleLike(index),
        ),
        context.verticalSizedBox(baseSize: 20),
        _SidebarButton(
          icon: Icons.mode_comment_outlined,
          label: FormatUtils.compactCount(reel.comments),
          onTap: () {},
        ),
        context.verticalSizedBox(baseSize: 20),
        _SidebarButton(
          icon: Icons.send_outlined,
          label: FormatUtils.compactCount(reel.shares),
          onTap: () {},
        ),
        context.verticalSizedBox(baseSize: 20),
        _SidebarButton(icon: Icons.more_horiz, label: '', onTap: () {}),
        context.verticalSizedBox(baseSize: 20),
        _SpinningDisc(avatarUrl: reel.userAvatar),
      ],
    );
  }
}

class _SidebarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SidebarButton({
    required this.icon,
    required this.label,
    this.color = AppTheme.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon,
              color: color, size: context.responsiveImageSize(baseSize: 30)),
          if (label.isNotEmpty) ...[
            context.verticalSizedBox(baseSize: 4),
            Text(
              label,
              style: AppTextStyle.labelSemiBold,
            ),
          ],
        ],
      ),
    );
  }
}

class _SpinningDisc extends StatefulWidget {
  final String avatarUrl;
  const _SpinningDisc({required this.avatarUrl});

  @override
  State<_SpinningDisc> createState() => _SpinningDiscState();
}

class _SpinningDiscState extends State<_SpinningDisc>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _ctrl,
      child: Container(
        width: context.responsiveImageSize(baseSize: 36),
        height: context.responsiveImageSize(baseSize: 36),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.textPrimary, width: 3),
          image: DecorationImage(
            image: CachedNetworkImageProvider(widget.avatarUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
