import 'package:reel/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

import 'package:reel/core/extension/responsive_extension.dart';
import 'package:reel/core/utils/text_style.dart';
import 'package:reel/presentation/search/ViewModel/search_viewmodel.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SearchViewModel>();
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Container(
          height: context.responsiveSize(baseSize: 36),
          decoration: BoxDecoration(
            color: AppTheme.divider,
            borderRadius: BorderRadius.circular(
              context.responsiveRadius(baseSize: 10),
            ),
          ),
          child: TextField(
            onChanged: vm.onSearch,
            style: AppTextStyle.hint,
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: AppTextStyle.mutedSmall,
              prefixIcon: Icon(
                Icons.search,
                color: AppTheme.textSecondary,
                size: context.responsiveImageSize(baseSize: 20),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: context.responsiveSize(baseSize: 8),
              ),
            ),
          ),
        ),
      ),
      body: GridView.builder(
        cacheExtent: 1000,
        padding: EdgeInsets.all(context.responsiveSize(baseSize: 1.5)),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 1.5,
          crossAxisSpacing: 1.5,
        ),
        itemCount: vm.results.length,
        itemBuilder: (_, i) {
          final item = vm.results[i];
          return Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: item['imageUrl'] as String,
                fit: BoxFit.cover,
              ),
              if (item['isVideo'] as bool)
                Positioned(
                  top: context.responsiveSize(baseSize: 6),
                  right: context.responsiveSize(baseSize: 6),
                  child: Icon(
                    Icons.play_circle_outline,
                    color: AppTheme.textPrimary,
                    size: context.responsiveImageSize(baseSize: 20),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
