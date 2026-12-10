import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_widgets.dart';

class HomeToolbar extends StatelessWidget {
  const HomeToolbar({
    super.key,
    required this.onCreatePost,
    required this.onSearch,
  });

  final VoidCallback onCreatePost;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 7, 12, 5),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              AppStrings.appName,
              style: TextStyle(
                color: AppColors.facebookBlue,
                fontSize: 27,
                fontWeight: FontWeight.w700,
                letterSpacing: -.9,
              ),
            ),
          ),
          _ToolbarAssetButton(
            asset: AppAssets.plusIcon,
            label: AppStrings.createTooltip,
            onPressed: onCreatePost,
          ),
          const SizedBox(width: 9),
          _ToolbarAssetButton(
            asset: AppAssets.searchIcon,
            label: AppStrings.search,
            onPressed: onSearch,
          ),
          const SizedBox(width: 9),
          _ToolbarAssetButton(
            asset: AppAssets.messengerIcon,
            label: AppStrings.messenger,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.comingSoon)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarAssetButton extends StatelessWidget {
  const _ToolbarAssetButton({
    required this.asset,
    required this.label,
    required this.onPressed,
  });

  final String asset;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Container(
          width: 38,
          height: 38,
          decoration: const BoxDecoration(
            color: AppColors.field,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Image.asset(asset, width: 21, height: 21, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class HomeTabBar extends StatelessWidget {
  const HomeTabBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const List<IconData> _icons = [
    Icons.home_filled,
    Icons.ondemand_video,
    Icons.storefront_outlined,
    Icons.person_outline,
    Icons.notifications_none,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 51,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: List.generate(_icons.length, (index) {
          final selected = index == selectedIndex;
          return Expanded(
            child: InkWell(
              onTap: () => onSelected(index),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: index == 3
                          ? Avatar(
                              asset: AppAssets.currentUser,
                              size: 27,
                              borderColor: selected
                                  ? AppColors.facebookBlue
                                  : null,
                            )
                          : Icon(
                              _icons[index],
                              size: 24,
                              color: selected
                                  ? AppColors.facebookBlue
                                  : AppColors.gray,
                            ),
                    ),
                  ),
                  Container(
                    height: 3,
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.facebookBlue
                          : Colors.transparent,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(3),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
