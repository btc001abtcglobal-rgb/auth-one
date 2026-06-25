import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const String _biometricEnabledKey = 'biometric_enabled';
  static const String _encryptionKeyKey = 'encryption_key';
  static const String _pinKey = 'pin_code';

  final FlutterSecureStorage _storage;

  static SecureStorageService? _instance;
  static SecureStorageService get instance {
    _instance ??= SecureStorageService._();
    return _instance!;
  }

  SecureStorageService._()
    : _storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
      );

  /// Biometric settings
  Future<bool> getBiometricEnabled() async {
    final value = await _storage.read(key: _biometricEnabledKey);
    return value == 'true';
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _storage.write(key: _biometricEnabledKey, value: enabled.toString());
  }

  /// Encryption key management
  Future<String?> getEncryptionKey() async {
    return await _storage.read(key: _encryptionKeyKey);
  }

  Future<void> setEncryptionKey(String key) async {
    await _storage.write(key: _encryptionKeyKey, value: key);
  }

  Future<void> deleteEncryptionKey() async {
    await _storage.delete(key: _encryptionKeyKey);
  }

  /// PIN code management
  Future<String?> getPinCode() async {
    return await _storage.read(key: _pinKey);
  }

  Future<void> setPinCode(String pin) async {
    await _storage.write(key: _pinKey, value: pin);
  }

  Future<void> deletePinCode() async {
    await _storage.delete(key: _pinKey);
  }

  /// Generic secure storage
  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  /// Clear all secure storage
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  /// Check if a key exists
  Future<bool> containsKey(String key) async {
    final value = await _storage.read(key: key);
    return value != null;
  }

  /// Get all keys
  Future<Map<String, String>> readAll() async {
    return await _storage.readAll();
  }
}
