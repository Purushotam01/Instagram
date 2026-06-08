import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/format_utils.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/data/models/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;

  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Header(post: post),
        _PostImage(post: post, onDoubleTap: onLike),
        _Actions(post: post, onLike: onLike, onSave: onSave),
        _LikesCaption(post: post),
        const Divider(color: AppTheme.cardDark, height: 1),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final PostModel post;
  const _Header({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.responsiveSize(baseSize: 12),
        vertical: context.responsiveSize(baseSize: 8),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: context.responsiveRadius(baseSize: 18),
            backgroundImage: CachedNetworkImageProvider(post.userAvatar),
          ),
          context.horizontalSizedBox(baseSize: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.username,
                  style: AppTextStyle.labelSemiBold,
                ),
                Text(
                  FormatUtils.timeAgo(post.createdAt),
                  style: AppTextStyle.caption,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: AppTheme.textPrimary),
        ],
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  final PostModel post;
  final VoidCallback onDoubleTap;
  const _PostImage({required this.post, required this.onDoubleTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap,
      child: CachedNetworkImage(
        imageUrl: post.imageUrl,
        width: double.infinity,
        height: context.responsiveImageSize(baseSize: 360),
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(
          height: context.responsiveImageSize(baseSize: 360),
          color: AppTheme.divider,
        ),
        errorWidget: (_, __, ___) => Container(
          height: context.responsiveImageSize(baseSize: 360),
          color: AppTheme.cardDark,
          child: const Icon(
            Icons.broken_image,
            color: AppTheme.textPrimary24,
            size: 48,
          ),
        ),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  const _Actions({
    required this.post,
    required this.onLike,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.responsiveSize(baseSize: 12),
        vertical: context.responsiveSize(baseSize: 8),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onLike,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                post.isLiked ? Icons.favorite : Icons.favorite_border,
                key: ValueKey(post.isLiked),
                color: post.isLiked ? AppTheme.primary : AppTheme.textPrimary,
                size: context.responsiveImageSize(baseSize: 28),
              ),
            ),
          ),
          context.horizontalSizedBox(baseSize: 16),
          Icon(
            Icons.mode_comment_outlined,
            color: AppTheme.textPrimary,
            size: context.responsiveImageSize(baseSize: 26),
          ),
          context.horizontalSizedBox(baseSize: 16),
          Icon(Icons.send_outlined,
              color: AppTheme.textPrimary,
              size: context.responsiveImageSize(baseSize: 26)),
          const Spacer(),
          GestureDetector(
            onTap: onSave,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                post.isSaved ? Icons.bookmark : Icons.bookmark_border,
                key: ValueKey(post.isSaved),
                color: AppTheme.textPrimary,
                size: context.responsiveImageSize(baseSize: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LikesCaption extends StatelessWidget {
  final PostModel post;
  const _LikesCaption({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.responsiveSize(baseSize: 12),
        0,
        context.responsiveSize(baseSize: 12),
        context.responsiveSize(baseSize: 12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${FormatUtils.compactCount(post.likes)} likes',
            style: AppTextStyle.labelSemiBold,
          ),
          context.verticalSizedBox(baseSize: 4),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${post.username} ',
                  style: AppTextStyle.labelSemiBold,
                ),
                TextSpan(
                  text: post.caption,
                  style: AppTextStyle.body,
                ),
              ],
            ),
          ),
          context.verticalSizedBox(baseSize: 4),
          Text(
            'View all ${post.comments} comments',
            style: AppTextStyle.mutedSmall,
          ),
        ],
      ),
    );
  }
}
