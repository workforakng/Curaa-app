/// Form validators shared by the authentication and profile screens.
///
/// Each method returns `null` when the value is valid, or the message to show
/// under the field. Kept free of Flutter imports so they can be unit-tested
/// with the plain Dart VM.
class Validators {
  Validators._();

  static final RegExp _email = RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');
  static final RegExp _phone = RegExp(r'^(\+?91[\s-]?)?[6-9]\d{9}$');
  static final RegExp _name = RegExp(r"^[A-Za-z][A-Za-z .'-]{1,49}$");

  static String? email(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter your email';
    if (!_email.hasMatch(text)) return 'Please enter a valid email';
    return null;
  }

  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  static String? required(String? value, String field) {
    if (value == null || value.trim().isEmpty) return 'Please enter your $field';
    return null;
  }

  static String? name(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter your name';
    if (!_name.hasMatch(text)) {
      return 'Please enter a valid name (letters, spaces, . \' - only)';
    }
    return null;
  }

  /// Optional phone field: empty is valid; otherwise an Indian 10-digit mobile
  /// number, optionally with the +91 country code.
  static String? phone(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return null;
    if (!_phone.hasMatch(text.replaceAll(' ', ''))) {
      return 'Please enter a valid 10-digit mobile number';
    }
    return null;
  }

  /// Normalises a phone number for storage: empty stays null, +91/91/spaces
  /// removed so the backend receives the 10-digit number.
  static String? normalisePhone(String? value) {
    final text = (value ?? '').replaceAll(RegExp(r'[\s-]'), '').trim();
    if (text.isEmpty) return null;
    var digits = text;
    if (digits.startsWith('+91')) {
      digits = digits.substring(3);
    } else if (digits.startsWith('91') && digits.length == 12) {
      digits = digits.substring(2);
    }
    return digits;
  }
}
