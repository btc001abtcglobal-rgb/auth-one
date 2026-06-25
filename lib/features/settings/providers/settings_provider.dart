import 'package:flutter/foundation.dart';
import '../../../core/services/secure_storage_service.dart';
import '../../../core/services/biometric_service.dart';

class SettingsProvider extends ChangeNotifier {
  final SecureStorageService _secureStorage = SecureStorageService.instance;
  final BiometricService _biometricService = BiometricService.instance;

  bool _biometricEnabled = false;
  bool _darkMode = false;
  bool _autoBackup = false;
  bool _showNotifications = true;
  String _sortOrder = 'name'; // 'name' or 'date'

  bool get biometricEnabled => _biometricEnabled;
  bool get darkMode => _darkMode;
  bool get autoBackup => _autoBackup;
  bool get showNotifications => _showNotifications;
  String get sortOrder => _sortOrder;

  SettingsProvider() {
    loadSettings();
  }

  /// Load settings from secure storage
  Future<void> loadSettings() async {
    _biometricEnabled = await _secureStorage.getBiometricEnabled();
    _darkMode = await _secureStorage.read('dark_mode') == 'true';
    _autoBackup = await _secureStorage.read('auto_backup') == 'true';
    _showNotifications =
        await _secureStorage.read('show_notifications') != 'false';
    _sortOrder = await _secureStorage.read('sort_order') ?? 'name';
    notifyListeners();
  }

  /// Toggle biometric authentication
  Future<bool> toggleBiometric() async {
    // Check if biometric is available
    final isAvailable = await _biometricService.isBiometricAvailable();
    if (!isAvailable) {
      return false;
    }

    // If enabling, authenticate first
    if (!_biometricEnabled) {
      final authenticated = await _biometricService.authenticate(
        reason: 'Authenticate to enable biometric lock',
      );
      if (!authenticated) {
        return false;
      }
    }

    _biometricEnabled = !_biometricEnabled;
    await _secureStorage.setBiometricEnabled(_biometricEnabled);
    notifyListeners();
    return true;
  }

  /// Set biometric enabled
  Future<void> setBiometricEnabled(bool enabled) async {
    _biometricEnabled = enabled;
    await _secureStorage.setBiometricEnabled(enabled);
    notifyListeners();
  }

  /// Toggle dark mode
  Future<void> toggleDarkMode() async {
    _darkMode = !_darkMode;
    await _secureStorage.write('dark_mode', _darkMode.toString());
    notifyListeners();
  }

  /// Set dark mode
  Future<void> setDarkMode(bool enabled) async {
    _darkMode = enabled;
    await _secureStorage.write('dark_mode', enabled.toString());
    notifyListeners();
  }

  /// Toggle auto backup
  Future<void> toggleAutoBackup() async {
    _autoBackup = !_autoBackup;
    await _secureStorage.write('auto_backup', _autoBackup.toString());
    notifyListeners();
  }

  /// Set auto backup
  Future<void> setAutoBackup(bool enabled) async {
    _autoBackup = enabled;
    await _secureStorage.write('auto_backup', enabled.toString());
    notifyListeners();
  }

  /// Toggle notifications
  Future<void> toggleNotifications() async {
    _showNotifications = !_showNotifications;
    await _secureStorage.write(
      'show_notifications',
      _showNotifications.toString(),
    );
    notifyListeners();
  }

  /// Set notifications
  Future<void> setNotifications(bool enabled) async {
    _showNotifications = enabled;
    await _secureStorage.write('show_notifications', enabled.toString());
    notifyListeners();
  }

  /// Set sort order
  Future<void> setSortOrder(String order) async {
    _sortOrder = order;
    await _secureStorage.write('sort_order', order);
    notifyListeners();
  }

  /// Check if biometric is available
  Future<bool> isBiometricAvailable() async {
    return await _biometricService.isBiometricAvailable();
  }

  /// Get available biometric types
  Future<String> getAvailableBiometrics() async {
    return await _biometricService.getAvailableBiometricNames();
  }

  /// Reset all settings
  Future<void> resetSettings() async {
    _biometricEnabled = false;
    _darkMode = false;
    _autoBackup = false;
    _showNotifications = true;
    _sortOrder = 'name';

    await _secureStorage.deleteAll();
    notifyListeners();
  }
}
