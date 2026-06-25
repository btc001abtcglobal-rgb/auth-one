import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  static BiometricService? _instance;
  static BiometricService get instance {
    _instance ??= BiometricService._();
    return _instance!;
  }

  BiometricService._();

  /// Check if biometric authentication is available on the device
  Future<bool> isBiometricAvailable() async {
    try {
      return await _auth.canCheckBiometrics || await _auth.isDeviceSupported();
    } on PlatformException {
      return false;
    }
  }

  /// Get list of available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException {
      return [];
    }
  }

  /// Authenticate using biometrics
  Future<bool> authenticate({
    String reason = 'Please authenticate to access your accounts',
    bool useErrorDialogs = true,
    bool stickyAuth = true,
  }) async {
    try {
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) {
        return false;
      }

      return await _auth.authenticate(
        localizedReason: reason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
          biometricOnly: false,
        ),
      );
    } on PlatformException catch (e) {
      debugPrint('Biometric authentication error: $e');
      return false;
    }
  }

  /// Check if device supports biometrics
  Future<bool> isDeviceSupported() async {
    try {
      return await _auth.isDeviceSupported();
    } on PlatformException {
      return false;
    }
  }

  /// Stop authentication (if in progress)
  Future<void> stopAuthentication() async {
    try {
      await _auth.stopAuthentication();
    } on PlatformException {
      // Ignore errors
    }
  }

  /// Get biometric type name for display
  String getBiometricTypeName(BiometricType type) {
    switch (type) {
      case BiometricType.face:
        return 'Face ID';
      case BiometricType.fingerprint:
        return 'Fingerprint';
      case BiometricType.iris:
        return 'Iris';
      case BiometricType.strong:
        return 'Strong Biometric';
      case BiometricType.weak:
        return 'Weak Biometric';
    }
  }

  /// Get available biometric names as a string
  Future<String> getAvailableBiometricNames() async {
    final biometrics = await getAvailableBiometrics();
    if (biometrics.isEmpty) {
      return 'None';
    }

    return biometrics.map((type) => getBiometricTypeName(type)).join(', ');
  }

  /// Check if specific biometric type is available
  Future<bool> hasBiometricType(BiometricType type) async {
    final biometrics = await getAvailableBiometrics();
    return biometrics.contains(type);
  }

  /// Check if fingerprint is available
  Future<bool> hasFingerprintSupport() async {
    return await hasBiometricType(BiometricType.fingerprint);
  }

  /// Check if face recognition is available
  Future<bool> hasFaceSupport() async {
    return await hasBiometricType(BiometricType.face);
  }
}
