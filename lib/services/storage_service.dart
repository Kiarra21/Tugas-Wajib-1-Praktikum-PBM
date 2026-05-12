import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class StorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: AppConstants.tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.tokenKey);
  }

  Future<void> saveUserName(String name) async {
    await _storage.write(key: AppConstants.userNameKey, value: name);
  }

  Future<String?> getUserName() async {
    return await _storage.read(key: AppConstants.userNameKey);
  }

  Future<void> saveUserNim(String nim) async {
    await _storage.write(key: AppConstants.userNimKey, value: nim);
  }

  Future<String?> getUserNim() async {
    return await _storage.read(key: AppConstants.userNimKey);
  }

  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
