import 'package:otp/otp.dart';
import 'dart:math';

class OTPService {
  /// Generate TOTP code
  String generateTOTP({
    required String secret,
    int digits = 6,
    int period = 30,
    String algorithm = 'SHA1',
  }) {
    try {
      // Decode base32 secret
      final decodedSecret = _decodeSecret(secret);

      // Generate TOTP
      final code = OTP.generateTOTPCodeString(
        decodedSecret,
        DateTime.now().millisecondsSinceEpoch,
        length: digits,
        interval: period,
        algorithm: _getAlgorithm(algorithm),
        isGoogle: true,
      );

      return code;
    } catch (e) {
      throw Exception('Failed to generate TOTP: $e');
    }
  }

  /// Get remaining seconds until next code
  int getRemainingSeconds({int period = 30}) {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return period - (now % period);
  }

  /// Get progress (0.0 to 1.0) for countdown timer
  double getProgress({int period = 30}) {
    final remaining = getRemainingSeconds(period: period);
    return remaining / period;
  }

  /// Decode base32 secret
  String _decodeSecret(String secret) {
    try {
      // Remove spaces and convert to uppercase
      final cleanSecret = secret.replaceAll(' ', '').toUpperCase();

      // Add padding if needed
      final paddedSecret = _addBase32Padding(cleanSecret);

      // Decode base32
      return paddedSecret;
    } catch (e) {
      throw Exception('Invalid secret format: $e');
    }
  }

  /// Add padding to base32 string
  String _addBase32Padding(String secret) {
    final remainder = secret.length % 8;
    if (remainder == 0) return secret;

    final padding = '=' * (8 - remainder);
    return secret + padding;
  }

  /// Get algorithm enum from string
  Algorithm _getAlgorithm(String algorithm) {
    switch (algorithm.toUpperCase()) {
      case 'SHA256':
        return Algorithm.SHA256;
      case 'SHA512':
        return Algorithm.SHA512;
      case 'SHA1':
      default:
        return Algorithm.SHA1;
    }
  }

  /// Validate secret format
  bool isValidSecret(String secret) {
    try {
      final cleanSecret = secret.replaceAll(' ', '').toUpperCase();
      // Check if it's valid base32
      final base32Regex = RegExp(r'^[A-Z2-7]+=*$');
      return base32Regex.hasMatch(cleanSecret);
    } catch (e) {
      return false;
    }
  }

  /// Generate random secret for testing
  String generateRandomSecret({int length = 32}) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
    final random = Random.secure();
    return List.generate(
      length,
      (index) => chars[random.nextInt(chars.length)],
    ).join();
  }

  /// Format secret with spaces for readability
  String formatSecret(String secret) {
    final cleanSecret = secret.replaceAll(' ', '');
    final chunks = <String>[];

    for (var i = 0; i < cleanSecret.length; i += 4) {
      final end = (i + 4 < cleanSecret.length) ? i + 4 : cleanSecret.length;
      chunks.add(cleanSecret.substring(i, end));
    }

    return chunks.join(' ');
  }
}
