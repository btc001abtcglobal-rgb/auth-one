import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/totp_account.dart';
import '../repositories/account_repository.dart';
import '../../../core/services/otp_service.dart';

class AccountProvider extends ChangeNotifier {
  final AccountRepository _repository = AccountRepository();
  final OTPService _otpService = OTPService();

  List<TOTPAccount> _accounts = [];
  bool _isLoading = false;
  String? _error;
  Timer? _refreshTimer;

  List<TOTPAccount> get accounts => _accounts;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get accountCount => _accounts.length;

  AccountProvider() {
    loadAccounts();
    _startAutoRefresh();
  }

  /// Load all accounts from database
  Future<void> loadAccounts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _accounts = _repository.getAllAccounts();

      // Migration to fix previous incorrect dummy data saving 'Hari' as issuer
      bool needsHiverefresh = false;
      for (final account in _accounts) {
        if (account.issuer == 'Hari') {
          account.issuer = 'Personal Account';
          await _repository.updateAccount(account);
          needsHiverefresh = true;
        }
      }
      if (needsHiverefresh) {
        _accounts = _repository.getAllAccounts();
      }

      // Auto-populate with dummy data if empty
      if (_accounts.isEmpty) {
        final personalAccount = TOTPAccount(
          id: '${DateTime.now().millisecondsSinceEpoch}_1',
          name: 'Hari',
          email: 'hari@gmail.com',
          secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
          issuer: 'Personal Account',
        );
        final businessAccount = TOTPAccount(
          id: '${DateTime.now().millisecondsSinceEpoch}_2',
          name: 'Zoho Books',
          email: 'admin@company.com',
          secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
          issuer: 'Business Account',
        );
        final childAccount = TOTPAccount(
          id: '${DateTime.now().millisecondsSinceEpoch}_3',
          name: 'Zoho Learn',
          email: 'child@family.com',
          secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
          issuer: 'Child Account',
        );

        await _repository.addAccount(personalAccount);
        await _repository.addAccount(businessAccount);
        await _repository.addAccount(childAccount);

        _accounts = _repository.getAllAccounts();
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add new account
  Future<bool> addAccount(TOTPAccount account) async {
    try {
      final added = await _repository.addAccount(account);
      _accounts.add(added);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Update existing account
  Future<bool> updateAccount(TOTPAccount account) async {
    try {
      await _repository.updateAccount(account);
      final index = _accounts.indexWhere((a) => a.id == account.id);
      if (index != -1) {
        _accounts[index] = account;
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Delete account
  Future<bool> deleteAccount(String id) async {
    try {
      await _repository.deleteAccount(id);
      _accounts.removeWhere((a) => a.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Get account by ID
  TOTPAccount? getAccountById(String id) {
    try {
      return _accounts.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Generate OTP for account
  String generateOTP(TOTPAccount account) {
    try {
      return _otpService.generateTOTP(
        secret: account.secret,
        digits: account.digits,
        period: account.period,
        algorithm: account.algorithm,
      );
    } catch (e) {
      return '------';
    }
  }

  /// Get remaining seconds for OTP
  int getRemainingSeconds(TOTPAccount account) {
    return _otpService.getRemainingSeconds(period: account.period);
  }

  /// Get progress for countdown
  double getProgress(TOTPAccount account) {
    return _otpService.getProgress(period: account.period);
  }

  /// Search accounts
  List<TOTPAccount> searchAccounts(String query) {
    if (query.isEmpty) return _accounts;
    return _repository.searchAccounts(query);
  }

  /// Sort accounts by name
  void sortByName() {
    _accounts = _repository.getAccountsSortedByName();
    notifyListeners();
  }

  /// Sort accounts by date
  void sortByDate({bool ascending = false}) {
    _accounts = _repository.getAccountsSortedByDate(ascending: ascending);
    notifyListeners();
  }

  /// Export accounts
  List<Map<String, dynamic>> exportAccounts() {
    return _repository.exportAccounts();
  }

  /// Import accounts
  Future<int> importAccounts(List<Map<String, dynamic>> accountsData) async {
    final imported = await _repository.importAccounts(accountsData);
    await loadAccounts();
    return imported;
  }

  /// Delete all accounts
  Future<void> deleteAllAccounts() async {
    await _repository.deleteAllAccounts();
    _accounts.clear();
    notifyListeners();
  }

  /// Start auto-refresh timer for OTP codes
  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Notify listeners every second to update countdown
      notifyListeners();
    });
  }

  /// Stop auto-refresh timer
  void stopAutoRefresh() {
    _refreshTimer?.cancel();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}
