class OTPParser {
  /// Parse otpauth:// URI
  static Map<String, dynamic>? parseOTPAuthUri(String uri) {
    try {
      if (!uri.startsWith('otpauth://')) {
        return null;
      }

      final parsedUri = Uri.parse(uri);

      // Extract type (totp or hotp)
      final type = parsedUri.host.toLowerCase();
      if (type != 'totp' && type != 'hotp') {
        return null;
      }

      // Extract label (issuer:account or just account)
      final label = Uri.decodeComponent(parsedUri.path.substring(1));
      String? issuer;
      String account;

      if (label.contains(':')) {
        final parts = label.split(':');
        issuer = parts[0];
        account = parts.sublist(1).join(':');
      } else {
        account = label;
      }

      // Extract query parameters
      final params = parsedUri.queryParameters;

      // Get secret (required)
      final secret = params['secret'];
      if (secret == null || secret.isEmpty) {
        return null;
      }

      // Get issuer from params if not in label
      issuer ??= params['issuer'];

      // Get optional parameters
      final digits = int.tryParse(params['digits'] ?? '6') ?? 6;
      final period = int.tryParse(params['period'] ?? '30') ?? 30;
      final algorithm = params['algorithm']?.toUpperCase() ?? 'SHA1';
      final counter = int.tryParse(params['counter'] ?? '0') ?? 0;

      return {
        'type': type,
        'account': account,
        'issuer': issuer,
        'secret': secret,
        'digits': digits,
        'period': period,
        'algorithm': algorithm,
        'counter': counter,
      };
    } catch (e) {
      return null;
    }
  }

  /// Generate otpauth:// URI from account data
  static String generateOTPAuthUri({
    required String account,
    required String secret,
    String? issuer,
    String type = 'totp',
    int digits = 6,
    int period = 30,
    String algorithm = 'SHA1',
    int? counter,
  }) {
    final label = issuer != null ? '$issuer:$account' : account;
    final encodedLabel = Uri.encodeComponent(label);

    final params = <String, String>{
      'secret': secret,
      'digits': digits.toString(),
      'algorithm': algorithm,
    };

    if (type == 'totp') {
      params['period'] = period.toString();
    } else if (type == 'hotp' && counter != null) {
      params['counter'] = counter.toString();
    }

    if (issuer != null) {
      params['issuer'] = issuer;
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return 'otpauth://$type/$encodedLabel?$queryString';
  }

  /// Extract account name and email from label
  static Map<String, String> parseAccountLabel(String label) {
    // Common patterns:
    // "email@example.com"
    // "Name (email@example.com)"
    // "Name"

    final emailRegex = RegExp(r'[\w\.-]+@[\w\.-]+\.\w+');
    final emailMatch = emailRegex.firstMatch(label);

    String name = label;
    String email = '';

    if (emailMatch != null) {
      email = emailMatch.group(0)!;
      // Remove email from name
      name = label.replaceAll(emailMatch.group(0)!, '').trim();
      // Remove parentheses if present
      name = name.replaceAll(RegExp(r'[()]'), '').trim();
    }

    // If name is empty, use email as name
    if (name.isEmpty && email.isNotEmpty) {
      name = email.split('@')[0];
    }

    return {'name': name.isNotEmpty ? name : 'Account', 'email': email};
  }

  /// Validate otpauth:// URI
  static bool isValidOTPAuthUri(String uri) {
    final parsed = parseOTPAuthUri(uri);
    return parsed != null && parsed['secret'] != null;
  }
}
