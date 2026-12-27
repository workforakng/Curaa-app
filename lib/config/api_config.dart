class ApiConfig {
  /// Backend base URL. Override per build without editing code, e.g.
  /// `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000`
  /// (the Android emulator's address for a host machine's localhost).
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );

  static const Duration timeout = Duration(seconds: 30);

  // API Endpoints
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String products = '/products';
  static const String services = '/services';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String pets = '/api/pets';
  static const String users = '/users';
}
