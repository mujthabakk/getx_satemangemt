import 'package:dio/dio.dart';
import 'package:getx_auth_series/core/constants/api_constants.dart';
import 'package:getx_auth_series/data/services/storage_service.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Dio HTTP client with base URL, interceptors, and auth header.
class ApiClient {
  ApiClient({StorageService? storageService})
      : _storage = storageService ?? StorageService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      ),
    );
    _dio.interceptors.addAll([
      _AuthInterceptor(_storage),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
    ]);
  }

  late final Dio _dio;
  final StorageService _storage;

  Dio get dio => _dio;
}

class _AuthInterceptor extends Interceptor {
  _AuthInterceptor(this._storage);

  final StorageService _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
