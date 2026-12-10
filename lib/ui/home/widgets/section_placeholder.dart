import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_widgets.dart';

class SectionPlaceholder extends StatelessWidget {
  const SectionPlaceholder({super.key, required this.index});

  final int index;

  static const List<String> _titles = [
    AppStrings.home,
    AppStrings.video,
    AppStrings.marketplace,
    AppStrings.profile,
    AppStrings.notifications,
  ];

  @override
  Widget build(BuildContext context) {
    if (index == 3) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Avatar(asset: AppAssets.currentUser, size: 92),
            const SizedBox(height: 16),
            const Text(
              AppStrings.currentUserName,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(AppStrings.comingSoon)),
              ),
              icon: const Icon(Icons.settings_outlined),
              label: const Text(AppStrings.accountSettings),
            ),
          ],
        ),
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_iconFor(index), size: 56, color: AppColors.gray),
          const SizedBox(height: 12),
          Text(
            _titles[index],
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            AppStrings.comingSoon,
            style: TextStyle(color: AppColors.gray),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(int selected) => switch (selected) {
    1 => Icons.ondemand_video,
    2 => Icons.storefront_outlined,
    4 => Icons.notifications_none,
    _ => Icons.home_filled,
  };
}
