import 'package:auth_one/features/auth/screens/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:auth_one/features/accounts/providers/account_provider.dart';
import 'package:auth_one/features/settings/providers/settings_provider.dart';

class AuthenticatorApp extends StatelessWidget {
  const AuthenticatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AccountProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'Authenticator',
            debugShowCheckedModeBanner: false,
            themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              brightness: Brightness.light,
              primaryColor: const Color(0xFF1132D4),
              scaffoldBackgroundColor: const Color(0xFFF6F6F8),
              fontFamily: 'Manrope',
              colorScheme: ColorScheme.light(
                primary: const Color(0xFF1132D4),
                surface: const Color(0xFFF6F6F8),
                onSurface: Colors.black87,
              ),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: const Color(0xFF1132D4),
              scaffoldBackgroundColor: const Color(0xFF101322),
              fontFamily: 'Manrope',
              colorScheme: ColorScheme.dark(
                primary: const Color(0xFF1132D4),
                surface: const Color(0xFF101322),
                onSurface: Colors.white70,
              ),
            ),
            home: const AuthenticatorWelcomePage(),
          );
        },
      ),
    );
  }
}
