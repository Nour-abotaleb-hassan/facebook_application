import 'package:flutter/material.dart';

import 'core/app_routes.dart';
import 'core/app_strings.dart';
import 'core/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FacebookApplication());
}

class FacebookApplication extends StatelessWidget {
  const FacebookApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.map,
    );
  }
}
