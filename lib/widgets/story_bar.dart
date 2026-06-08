import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/data/models/story_model.dart';

class StoryBar extends StatelessWidget {
  final List<StoryModel> stories;
  const StoryBar({super.key, required this.stories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.responsiveImageSize(baseSize: 120),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: context.responsiveSize(baseSize: 8),
          vertical: context.responsiveSize(baseSize: 8),
        ),
        itemCount: stories.length,
        itemBuilder: (_, i) => _StoryBubble(story: stories[i]),
      ),
    );
  }
}

class _StoryBubble extends StatelessWidget {
  final StoryModel story;
  const _StoryBubble({required this.story});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: SizedBox(
        width: context.responsiveImageSize(baseSize: 70),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.responsiveSize(baseSize: 4),
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: story.isSeen ? null : AppTheme.storyGradient,
                      color: story.isSeen ? AppTheme.storySeen : null,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: AppTheme.background,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: context.responsiveRadius(baseSize: 26),
                        backgroundImage: CachedNetworkImageProvider(story.avatarUrl),
                      ),
                    ),
                  ),
                  if (story.isOwn)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: AppTheme.igBlue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: AppTheme.textPrimary,
                          size: 13,
                        ),
                      ),
                    ),
                ],
              ),
              context.verticalSizedBox(baseSize: 4),
              Text(
                story.username,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyle.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
