import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:getx_auth_series/core/constants/storage_constants.dart';

/// Handles secure persistence of token and user id.
class StorageService {
  StorageService() : _storage = const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<void> saveToken(String token) async {
    await _storage.write(key: StorageConstants.token, value: token);
  }

  Future<String?> getToken() async {
    return _storage.read(key: StorageConstants.token);
  }

  Future<void> saveUserId(String userId) async {
    await _storage.write(key: StorageConstants.userId, value: userId);
  }

  Future<String?> getUserId() async {
    return _storage.read(key: StorageConstants.userId);
  }

  Future<void> clearAll() async {
    await _storage.delete(key: StorageConstants.token);
    await _storage.delete(key: StorageConstants.userId);
  }
}
