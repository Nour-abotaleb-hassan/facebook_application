import 'package:flutter/material.dart';

import '../ui/auth/create_account_screen.dart';
import '../ui/auth/forgot_password_screen.dart';
import '../ui/auth/login_screen.dart';
import '../ui/home/home_screen.dart';
import '../ui/splash/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String createAccount = '/create-account';
  static const String home = '/home';

  static Map<String, WidgetBuilder> get map => {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    createAccount: (_) => const CreateAccountScreen(),
    home: (_) => const HomeScreen(),
  };
}
