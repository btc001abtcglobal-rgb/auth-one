import 'package:hive/hive.dart';

part 'totp_account.g.dart';

@HiveType(typeId: 0)
class TOTPAccount extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String name;

  @HiveField(2)
  late String email;

  @HiveField(3)
  late String secret;

  @HiveField(4)
  String? issuer;

  @HiveField(5)
  int digits;

  @HiveField(6)
  int period;

  @HiveField(7)
  String algorithm;

  @HiveField(8)
  String? logoUrl;

  @HiveField(9)
  late DateTime createdAt;

  @HiveField(10)
  DateTime? updatedAt;

  TOTPAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.secret,
    this.issuer,
    this.digits = 6,
    this.period = 30,
    this.algorithm = 'SHA1',
    this.logoUrl,
    DateTime? createdAt,
    this.updatedAt,
  }) {
    this.createdAt = createdAt ?? DateTime.now();
  }

  // Convert to Map for JSON serialization
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'secret': secret,
      'issuer': issuer,
      'digits': digits,
      'period': period,
      'algorithm': algorithm,
      'logoUrl': logoUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Create from Map
  factory TOTPAccount.fromMap(Map<String, dynamic> map) {
    return TOTPAccount(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      secret: map['secret'] as String,
      issuer: map['issuer'] as String?,
      digits: map['digits'] as int? ?? 6,
      period: map['period'] as int? ?? 30,
      algorithm: map['algorithm'] as String? ?? 'SHA1',
      logoUrl: map['logoUrl'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
    );
  }

  // Copy with method for updates
  TOTPAccount copyWith({
    String? id,
    String? name,
    String? email,
    String? secret,
    String? issuer,
    int? digits,
    int? period,
    String? algorithm,
    String? logoUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TOTPAccount(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      secret: secret ?? this.secret,
      issuer: issuer ?? this.issuer,
      digits: digits ?? this.digits,
      period: period ?? this.period,
      algorithm: algorithm ?? this.algorithm,
      logoUrl: logoUrl ?? this.logoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'TOTPAccount(id: $id, name: $name, email: $email, issuer: $issuer)';
  }
}
