import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_strings.dart';
import '../../core/app_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1300), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Center(child: FacebookMark(size: 78))),
            Padding(
              padding: EdgeInsets.only(bottom: 28),
              child: Column(
                children: [
                  Text(
                    'from',
                    style: TextStyle(color: AppColors.gray, fontSize: 12),
                  ),
                  SizedBox(height: 2),
                  Text(
                    AppStrings.meta,
                    style: TextStyle(
                      color: AppColors.facebookBlue,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
