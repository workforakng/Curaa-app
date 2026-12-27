import 'package:dio/dio.dart';
import '../../config/api_config.dart';
import '../../core/utils/storage_helper.dart';
import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.timeout,
        receiveTimeout: ApiConfig.timeout,
        headers: {
          ApiConstants.contentType: 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageHelper.getToken();
          if (token != null) {
            options.headers[ApiConstants.authorization] =
            '${ApiConstants.bearer} $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          _handleError(error);
          return handler.next(error);
        },
      ),
    );
  }

  Never _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw const NetworkException('Connection timed out. Check your internet and try again.');
      case DioExceptionType.badResponse:
        throw ServerException(
          _messageFromResponse(error.response),
          statusCode: error.response?.statusCode,
          cause: error,
        );
      case DioExceptionType.cancel:
        throw const NetworkException('Request cancelled');
      case DioExceptionType.connectionError:
        throw NetworkException('Could not reach the server. Check your internet and try again.', cause: error);
      default:
        throw NetworkException('Network error', cause: error);
    }
  }

  /// Reads a server error message without assuming the body is a JSON map:
  /// proxies and some backends answer with plain text or a list.
  String _messageFromResponse(Response? response) {
    final data = response?.data;
    if (data is Map && data['message'] is String && (data['message'] as String).isNotEmpty) {
      return data['message'] as String;
    }
    if (data is Map && data['detail'] is String && (data['detail'] as String).isNotEmpty) {
      return data['detail'] as String;
    }
    if (data is String && data.trim().isNotEmpty && data.length <= 200) {
      return data.trim();
    }
    final code = response?.statusCode;
    return code == null ? 'Server error' : 'Server error ($code)';
  }

  // Generic methods
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return await _dio.post(path, data: data);
  }

  Future<Response> put(String path, {dynamic data}) async {
    return await _dio.put(path, data: data);
  }

  Future<Response> delete(String path) async {
    return await _dio.delete(path);
  }
}
