import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_strings.dart';
import '../../core/app_widgets.dart';
import '../../core/form_validators.dart';
import 'auth_page_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  const AuthPageHeader(
                    title: AppStrings.appName,
                    description: AppStrings.loginWelcome,
                  ),
                  const SizedBox(height: 28),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthTextField(
                          controller: _identifierController,
                          hint: AppStrings.emailHint,
                          validator: FormValidators.emailOrPhone,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        AuthTextField(
                          controller: _passwordController,
                          hint: AppStrings.passwordHint,
                          validator: FormValidators.password,
                          obscureText: !_passwordVisible,
                          textInputAction: TextInputAction.done,
                          suffix: IconButton(
                            tooltip: _passwordVisible
                                ? AppStrings.hidePassword
                                : AppStrings.showPassword,
                            onPressed: () => setState(
                              () => _passwordVisible = !_passwordVisible,
                            ),
                            icon: Icon(
                              _passwordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.gray,
                              size: 21,
                            ),
                          ),
                          onFieldSubmitted: (_) => _login(),
                        ),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          label: AppStrings.login,
                          onPressed: _login,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.forgotPassword),
                    child: const Text(
                      AppStrings.forgotPassword,
                      style: TextStyle(
                        color: AppColors.facebookBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(color: AppColors.divider, height: 1),
                  ),
                  PrimaryButton(
                    label: AppStrings.createAccount,
                    outlined: true,
                    foregroundColor: AppColors.facebookBlue,
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.createAccount),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    AppStrings.meta,
                    style: TextStyle(
                      color: AppColors.gray,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
