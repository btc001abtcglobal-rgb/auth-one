import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/totp_account.dart';
import '../../../core/services/storage_service.dart';

class AccountRepository {
  final Box<TOTPAccount> _box;
  final Uuid _uuid = const Uuid();

  AccountRepository() : _box = StorageService.instance.accountsBox;

  /// Get all accounts
  List<TOTPAccount> getAllAccounts() {
    return _box.values.toList();
  }

  /// Get account by ID
  TOTPAccount? getAccountById(String id) {
    return _box.values.firstWhere(
      (account) => account.id == id,
      orElse: () => throw Exception('Account not found'),
    );
  }

  /// Add new account
  Future<TOTPAccount> addAccount(TOTPAccount account) async {
    // Generate ID if not provided
    if (account.id.isEmpty) {
      account.id = _uuid.v4();
    }

    // Set timestamps
    account.createdAt = DateTime.now();
    account.updatedAt = DateTime.now();

    // Save to Hive
    await _box.put(account.id, account);

    return account;
  }

  /// Update existing account
  Future<TOTPAccount> updateAccount(TOTPAccount account) async {
    if (!_box.containsKey(account.id)) {
      throw Exception('Account not found');
    }

    // Update timestamp
    account.updatedAt = DateTime.now();

    // Save to Hive
    await _box.put(account.id, account);

    return account;
  }

  /// Delete account
  Future<void> deleteAccount(String id) async {
    if (!_box.containsKey(id)) {
      throw Exception('Account not found');
    }

    await _box.delete(id);
  }

  /// Delete all accounts
  Future<void> deleteAllAccounts() async {
    await _box.clear();
  }

  /// Check if account exists
  bool accountExists(String id) {
    return _box.containsKey(id);
  }

  /// Get accounts count
  int getAccountsCount() {
    return _box.length;
  }

  /// Search accounts by name or email
  List<TOTPAccount> searchAccounts(String query) {
    final lowerQuery = query.toLowerCase();
    return _box.values.where((account) {
      return account.name.toLowerCase().contains(lowerQuery) ||
          account.email.toLowerCase().contains(lowerQuery) ||
          (account.issuer?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  /// Get accounts by issuer
  List<TOTPAccount> getAccountsByIssuer(String issuer) {
    return _box.values.where((account) {
      return account.issuer?.toLowerCase() == issuer.toLowerCase();
    }).toList();
  }

  /// Sort accounts by name
  List<TOTPAccount> getAccountsSortedByName() {
    final accounts = getAllAccounts();
    accounts.sort((a, b) => a.name.compareTo(b.name));
    return accounts;
  }

  /// Sort accounts by creation date
  List<TOTPAccount> getAccountsSortedByDate({bool ascending = false}) {
    final accounts = getAllAccounts();
    accounts.sort((a, b) {
      return ascending
          ? a.createdAt.compareTo(b.createdAt)
          : b.createdAt.compareTo(a.createdAt);
    });
    return accounts;
  }

  /// Export accounts to JSON
  List<Map<String, dynamic>> exportAccounts() {
    return _box.values.map((account) => account.toMap()).toList();
  }

  /// Import accounts from JSON
  Future<int> importAccounts(List<Map<String, dynamic>> accountsData) async {
    int imported = 0;
    for (final data in accountsData) {
      try {
        final account = TOTPAccount.fromMap(data);
        await addAccount(account);
        imported++;
      } catch (e) {
        // Skip invalid accounts
        continue;
      }
    }
    return imported;
  }
}
