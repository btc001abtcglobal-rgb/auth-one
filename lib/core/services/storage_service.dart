import 'package:hive_flutter/hive_flutter.dart';
import 'package:auth_one/features/accounts/models/totp_account.dart';

class StorageService {
  static const String accountsBoxName = 'accounts';
  static const String settingsBoxName = 'settings';

  static StorageService? _instance;
  static StorageService get instance => _instance!;

  Box<TOTPAccount>? _accountsBox;
  Box? _settingsBox;

  StorageService._();

  /// Initialize Hive and open boxes
  static Future<void> init() async {
    if (_instance != null) return;

    _instance = StorageService._();

    // Initialize Hive
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TOTPAccountAdapter());
    }

    // Open boxes
    await _instance!._openBoxes();
  }

  Future<void> _openBoxes() async {
    _accountsBox = await Hive.openBox<TOTPAccount>(accountsBoxName);
    _settingsBox = await Hive.openBox(settingsBoxName);
  }

  /// Get accounts box
  Box<TOTPAccount> get accountsBox {
    if (_accountsBox == null || !_accountsBox!.isOpen) {
      throw Exception('Accounts box is not initialized');
    }
    return _accountsBox!;
  }

  /// Get settings box
  Box get settingsBox {
    if (_settingsBox == null || !_settingsBox!.isOpen) {
      throw Exception('Settings box is not initialized');
    }
    return _settingsBox!;
  }

  /// Close all boxes
  Future<void> close() async {
    await _accountsBox?.close();
    await _settingsBox?.close();
  }

  /// Clear all data (for testing/reset)
  Future<void> clearAll() async {
    await _accountsBox?.clear();
    await _settingsBox?.clear();
  }

  /// Delete all boxes and data
  Future<void> deleteAll() async {
    await Hive.deleteBoxFromDisk(accountsBoxName);
    await Hive.deleteBoxFromDisk(settingsBoxName);
  }
}
