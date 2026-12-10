import 'app_strings.dart';

class FormValidators {
  FormValidators._();

  static String? emailOrPhone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.requiredField;

    final email = RegExp(
      r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
      caseSensitive: false,
    );
    final phone = RegExp(r'^\+?[0-9][0-9 ()-]{6,17}$');
    if (email.hasMatch(text) || phone.hasMatch(text)) return null;
    return AppStrings.invalidEmail;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return AppStrings.requiredField;
    final strong = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$',
    );
    if (strong.hasMatch(text)) return null;
    return AppStrings.weakPassword;
  }

  static String? fullName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.requiredField;
    if (text.length < 3 || !text.contains(' ')) return AppStrings.nameTooShort;
    return null;
  }
}
