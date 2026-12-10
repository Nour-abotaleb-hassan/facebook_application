import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_strings.dart';
import '../../core/app_widgets.dart';
import '../../core/form_validators.dart';
import 'auth_page_header.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _passwordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _identifierController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _confirmPassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.requiredField;
    if (value != _passwordController.text) return AppStrings.passwordMismatch;
    return null;
  }

  void _createAccount() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  const AuthPageHeader(
                    title: AppStrings.createAccountTitle,
                    description: AppStrings.loginWelcome,
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthTextField(
                          controller: _nameController,
                          hint: AppStrings.firstName,
                          validator: FormValidators.fullName,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        AuthTextField(
                          controller: _identifierController,
                          hint: AppStrings.emailOrPhone,
                          validator: FormValidators.emailOrPhone,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        AuthTextField(
                          controller: _passwordController,
                          hint: AppStrings.newPassword,
                          validator: FormValidators.password,
                          obscureText: !_passwordVisible,
                          textInputAction: TextInputAction.next,
                          suffix: _PasswordToggle(
                            visible: _passwordVisible,
                            onPressed: () => setState(
                              () => _passwordVisible = !_passwordVisible,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        AuthTextField(
                          controller: _confirmController,
                          hint: AppStrings.confirmPassword,
                          validator: _confirmPassword,
                          obscureText: !_passwordVisible,
                          textInputAction: TextInputAction.done,
                          suffix: _PasswordToggle(
                            visible: _passwordVisible,
                            onPressed: () => setState(
                              () => _passwordVisible = !_passwordVisible,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        PrimaryButton(
                          label: AppStrings.createAccount,
                          onPressed: _createAccount,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => route.isFirst,
                    ),
                    child: const Text(
                      AppStrings.login,
                      style: TextStyle(
                        color: AppColors.facebookBlue,
                        fontWeight: FontWeight.w600,
                      ),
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

class _PasswordToggle extends StatelessWidget {
  const _PasswordToggle({required this.visible, required this.onPressed});

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: visible ? AppStrings.hidePassword : AppStrings.showPassword,
      onPressed: onPressed,
      icon: Icon(
        visible ? Icons.visibility_off : Icons.visibility,
        color: AppColors.gray,
        size: 21,
      ),
    );
  }
}
