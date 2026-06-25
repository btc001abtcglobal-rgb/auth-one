import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../features/auth/screens/welcome_page.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/biometric_lock_screen.dart';
import '../features/accounts/screens/home_screen.dart';
import '../features/accounts/screens/add_screen.dart';
import '../features/accounts/screens/account_details_screen.dart';
import '../features/security/screens/qr_scanner_screen.dart';
import '../features/security/screens/mfa_screen.dart';
import '../features/security/screens/security_settings_screen.dart';
import '../features/settings/screens/setting.dart';
import '../features/settings/screens/notification_preferences_screen.dart';
import '../features/settings/screens/backup_restore_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/profile/screens/about_screen.dart';
import '../features/profile/screens/help_support_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.welcome:
        return MaterialPageRoute(
          builder: (_) => const AuthenticatorWelcomePage(),
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const AuthenticatorLoginPage(),
        );

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const AuthenticatorHomePage());

      case AppRoutes.addAccount:
        return MaterialPageRoute(builder: (_) => const AddAccountPage());

      case AppRoutes.accountDetails:
        final account = settings.arguments as dynamic;
        return MaterialPageRoute(
          builder: (_) => AccountDetailsScreen(account: account),
        );

      case AppRoutes.qrScanner:
        return MaterialPageRoute(builder: (_) => const QRScannerScreen());

      case AppRoutes.biometricLock:
        return MaterialPageRoute(builder: (_) => const BiometricLockScreen());

      case AppRoutes.settings:
        return MaterialPageRoute(
          builder: (_) => const AuthenticatorSettingsPage(),
        );

      case AppRoutes.securitySettings:
        return MaterialPageRoute(
          builder: (_) => const SecuritySettingsScreen(),
        );

      case AppRoutes.notificationPreferences:
        return MaterialPageRoute(
          builder: (_) => const NotificationPreferencesScreen(),
        );

      case AppRoutes.backupRestore:
        return MaterialPageRoute(builder: (_) => const BackupRestoreScreen());

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case AppRoutes.about:
        return MaterialPageRoute(builder: (_) => const AboutScreen());

      case AppRoutes.helpSupport:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());

      case AppRoutes.mfa:
        return MaterialPageRoute(builder: (_) => const MFAScreen());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Route not found')),
      ),
    );
  }
}
