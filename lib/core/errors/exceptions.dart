/// Errors thrown by [ApiService] and repositories, carrying a message that can
/// be shown to the user instead of a generic Exception string.
class AppException implements Exception {
  final String message;
  final int? statusCode;
  final Object? cause;

  const AppException(this.message, {this.statusCode, this.cause});

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException(super.message, {super.cause});
}

class ServerException extends AppException {
  const ServerException(super.message, {super.statusCode, super.cause});
}
