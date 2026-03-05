import 'package:dio/dio.dart';
import 'package:getx_auth_series/core/constants/api_constants.dart';
import 'package:getx_auth_series/core/network/api_client.dart';
import 'package:getx_auth_series/data/models/auth_response.dart';
import 'package:getx_auth_series/data/models/login_request.dart';
import 'package:getx_auth_series/data/models/signup_request.dart';
import 'package:getx_auth_series/data/models/user.dart';
import 'package:getx_auth_series/data/services/storage_service.dart';

String messageFromError(dynamic e) {
  if (e is DioException) {
    final res = e.response;
    if (res?.data is Map && (res!.data as Map).containsKey('message')) {
      return (res.data as Map)['message'] as String? ?? e.message ?? 'Request failed';
    }
    return e.message ?? 'Request failed';
  }
  return e.toString().replaceFirst('Exception: ', '');
}

class AuthService {
  AuthService({
    ApiClient? apiClient,
    StorageService? storageService,
  })  : _dio = (apiClient ?? ApiClient(storageService: storageService)).dio,
        _storage = storageService ?? StorageService();

  final Dio _dio;
  final StorageService _storage;

  User? _currentUser;
  User? get currentUser => _currentUser;
  void setUser(User user) => _currentUser = user;
  void clearUser() => _currentUser = null;

  Future<AuthResponse> login(LoginRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.login,
      data: request.toJson(),
    );
    final auth = AuthResponse.fromJson(response.data!);
    await _storage.saveToken(auth.token);
    await _storage.saveUserId(auth.user.id.toString());
    _currentUser = auth.user;
    return auth;
  }

  Future<AuthResponse> signup(SignupRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.signup,
      data: request.toJson(),
    );
    final auth = AuthResponse.fromJson(response.data!);
    await _storage.saveToken(auth.token);
    await _storage.saveUserId(auth.user.id.toString());
    _currentUser = auth.user;
    return auth;
  }

  Future<void> logout() async {
    await _storage.clearAll();
    _currentUser = null;
  }

  Future<bool> hasToken() async {
    final token = await _storage.getToken();
    return token != null && token.isNotEmpty;
  }
}
