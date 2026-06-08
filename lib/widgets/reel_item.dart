import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/reels/ViewModel/reels_viewmodel.dart';
import 'package:reel/widgets/reel_actions_sidebar.dart';

class ReelItem extends StatefulWidget {
  final int index;
  const ReelItem({super.key, required this.index});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  VideoPlayerController? _ctrl;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncController();
  }

  void _syncController() {
    final vm = context.read<ReelsViewModel>();
    final newCtrl = vm.controllerAt(widget.index);
    if (newCtrl == _ctrl) return;
    _ctrl?.removeListener(_onControllerChanged);
    _ctrl = newCtrl;
    _ctrl?.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _ctrl?.removeListener(_onControllerChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ReelsViewModel>();
    final reel = vm.reels[widget.index];

    final latestCtrl = vm.controllerAt(widget.index);
    if (latestCtrl != _ctrl) {
      _ctrl?.removeListener(_onControllerChanged);
      _ctrl = latestCtrl;
      _ctrl?.addListener(_onControllerChanged);
    }

    final bool ready = _ctrl != null && _ctrl!.value.isInitialized;
    final String? initError = vm.initErrorAt(widget.index);

    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => vm.toggleMute(widget.index),
          child: ready
              ? FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _ctrl!.value.size.width,
                    height: _ctrl!.value.size.height,
                    child: VideoPlayer(_ctrl!),
                  ),
                )
              : initError != null
                  ? _ErrorWidget(
                      errorText: initError,
                      onRetry: () => vm.retryInit(widget.index),
                    )
                  : const _LoadingWidget(),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.transparent,
                  AppTheme.transparent,
                  AppTheme.background.withOpacity(0.3),
                  AppTheme.background.withOpacity(0.7),
                ],
                stops: const [0.0, 0.5, 0.75, 1.0],
              ),
            ),
          ),
        ),
        if (vm.isMuted(widget.index))
          const Center(
            child:
                Icon(Icons.volume_off_rounded, color: AppTheme.textPrimary54, size: 60),
          ),
        Positioned(
          right: context.responsiveSize(baseSize: 12),
          bottom: context.responsiveSize(baseSize: 100),
          child: ReelActionsSidebar(index: widget.index),
        ),
        Positioned(
          left: context.responsiveSize(baseSize: 12),
          right: context.responsiveSize(baseSize: 80),
          bottom: context.responsiveSize(baseSize: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: context.responsiveRadius(baseSize: 18),
                    backgroundImage: CachedNetworkImageProvider(reel.userAvatar),
                  ),
                  context.horizontalSizedBox(baseSize: 10),
                  Text('@${reel.username}', style: AppTextStyle.titleSemiBold),
                  context.horizontalSizedBox(baseSize: 10),
                  if (!reel.isFollowing)
                    GestureDetector(
                      onTap: () => vm.toggleFollow(widget.index),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.responsiveSize(baseSize: 14),
                          vertical: context.responsiveSize(baseSize: 4),
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.textPrimary),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child:
                            Text('Follow', style: AppTextStyle.labelSemiBold),
                      ),
                    ),
                ],
              ),
              context.verticalSizedBox(baseSize: 8),
              Text(reel.caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.body),
              context.verticalSizedBox(baseSize: 8),
              Row(
                children: [
                  Icon(Icons.music_note_rounded,
                      color: AppTheme.textPrimary,
                      size: context.responsiveImageSize(baseSize: 14)),
                  context.horizontalSizedBox(baseSize: 4),
                  Expanded(
                    child: Text(reel.audioName,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodySmall),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();
  @override
  Widget build(BuildContext context) => Container(
        color: AppTheme.background,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppTheme.textPrimary,
            strokeWidth: 1.5,
          ),
        ),
      );
}

class _ErrorWidget extends StatelessWidget {
  final String errorText;
  final VoidCallback onRetry;
  const _ErrorWidget({required this.errorText, required this.onRetry});

  @override
  Widget build(BuildContext context) => Container(
        color: AppTheme.background,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off_rounded,
                  color: AppTheme.textSecondary, size: 48),
              const SizedBox(height: 12),
              Text('Could not load video', style: AppTextStyle.muted),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  errorText,
                  style:
                      AppTextStyle.bodySmall.copyWith(color: AppTheme.divider),
                  textAlign: TextAlign.center,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: onRetry,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.textSecondary),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Retry', style: AppTextStyle.labelSemiBold),
                ),
              ),
            ],
          ),
        ),
      );
}
