import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_widgets.dart';

class AuthPageHeader extends StatelessWidget {
  const AuthPageHeader({super.key, required this.title, this.description});

  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const FacebookMark(size: 58),
        const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 8),
          Text(
            description!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.gray,
              fontSize: 15,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }
}
