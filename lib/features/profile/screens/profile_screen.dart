import 'package:flutter/material.dart';
import '../widgets/profile_option.dart';
import '../../security/screens/security_settings_screen.dart';
import '../../settings/screens/notification_preferences_screen.dart';
import '../../settings/screens/backup_restore_screen.dart';
import 'help_support_screen.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen
                ? 16
                : isLargeScreen
                ? 32
                : 24,
          ),
          child: Column(
            children: [
              // Profile Header
              _buildProfileHeader(context, isSmallScreen, isLargeScreen),

              const SizedBox(height: 24),

              // Profile Options
              Expanded(child: _buildProfileOptions(context, isSmallScreen)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    bool isSmallScreen,
    bool isLargeScreen,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(top: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              colorScheme.surface,
              colorScheme.surface.withValues(alpha: 0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: isSmallScreen ? 60 : 70,
              height: isSmallScreen ? 60 : 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withValues(alpha: 0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.person,
                size: isSmallScreen ? 30 : 35,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'User Name',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 18 : 20,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'user@example.com',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 13 : 14,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.primary.withValues(alpha: 0.1),
                ),
                child: Icon(
                  Icons.edit,
                  size: isSmallScreen ? 18 : 20,
                  color: colorScheme.primary,
                ),
              ),
              onPressed: () {
                // Edit profile
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOptions(BuildContext context, bool isSmallScreen) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        ProfileOption(
          icon: Icons.security_rounded,
          title: 'Security Settings',
          subtitle: 'Manage your security preferences',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SecuritySettingsScreen(),
            ),
          ),
          isSmallScreen: isSmallScreen,
        ),
        ProfileOption(
          icon: Icons.notifications_rounded,
          title: 'Notification Preferences',
          subtitle: 'Customize your notifications',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NotificationPreferencesScreen(),
            ),
          ),
          isSmallScreen: isSmallScreen,
        ),
        ProfileOption(
          icon: Icons.backup_rounded,
          title: 'Backup & Restore',
          subtitle: 'Secure your data',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const BackupRestoreScreen(),
            ),
          ),
          isSmallScreen: isSmallScreen,
        ),
        ProfileOption(
          icon: Icons.help_center_rounded,
          title: 'Help & Support',
          subtitle: 'Get help and support',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HelpSupportScreen()),
          ),
          isSmallScreen: isSmallScreen,
        ),
        ProfileOption(
          icon: Icons.info_rounded,
          title: 'About',
          subtitle: 'App information and version',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutScreen()),
          ),
          isSmallScreen: isSmallScreen,
        ),
        const SizedBox(height: 16),
        ProfileOption(
          icon: Icons.logout_rounded,
          title: 'Logout',
          subtitle: 'Sign out of your account',
          onTap: () => _showLogoutDialog(context),
          isSmallScreen: isSmallScreen,
          isLogout: true,
        ),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.logout_rounded,
                  size: 48,
                  color: Colors.red.withValues(alpha: 0.8),
                ),
                const SizedBox(height: 16),
                Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Are you sure you want to logout?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          // TODO: Implement logout functionality
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
