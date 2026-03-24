class EmailValidator {
  static String? validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return EmailErrorMessages.emptyEmail;
    }

    if (value.length < 5) {
      return EmailErrorMessages.tooShort;
    }

    if (value.length > 254) {
      return EmailErrorMessages.tooLong;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return EmailErrorMessages.invalidEmail;
    }

    return null;
  }
}

class EmailErrorMessages {
  static const String emptyEmail = 'Email is required';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String tooShort = 'Email is too short';
  static const String tooLong = 'Email is too long';
}
