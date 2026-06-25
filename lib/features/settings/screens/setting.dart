import 'package:flutter/material.dart';

class AuthenticatorSettingsPage extends StatefulWidget {
  const AuthenticatorSettingsPage({super.key});

  @override
  State<AuthenticatorSettingsPage> createState() =>
      _AuthenticatorSettingsPageState();
}

class _AuthenticatorSettingsPageState extends State<AuthenticatorSettingsPage> {
  bool darkMode = true;
  bool biometricUnlock = false;
  bool cloudBackup = true;
  bool autoLock = true;
  bool hapticFeedback = true;

  int selectedIndex = 2; // Settings tab

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Enhanced Header
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 20,
                vertical: isSmallScreen ? 12 : 16,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.primary.withValues(alpha: 0.1),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: colorScheme.primary,
                        size: isSmallScreen ? 20 : 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 48), // Balance the layout
                ],
              ),
            ),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 16 : 20,
                  vertical: isSmallScreen ? 16 : 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Section
                    _buildProfileSection(colorScheme, isSmallScreen),

                    const SizedBox(height: 32),

                    // Appearance Section
                    _buildSectionHeader('Appearance', isSmallScreen),
                    const SizedBox(height: 12),
                    _buildSettingsCard(colorScheme, [
                      _buildSettingItem(
                        context: context,
                        icon: Icons.dark_mode_outlined,
                        title: 'Dark Mode',
                        subtitle: 'Save your eyes and your battery',
                        trailing: Switch(
                          value: darkMode,
                          onChanged: (val) {
                            setState(() {
                              darkMode = val;
                            });
                          },
                          activeThumbColor: colorScheme.primary,
                        ),
                        isSmallScreen: isSmallScreen,
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.palette_outlined,
                        title: 'Theme Color',
                        subtitle: 'Choose your accent color',
                        trailing: Container(
                          width: isSmallScreen ? 24 : 28,
                          height: isSmallScreen ? 24 : 28,
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.2,
                              ),
                              width: 2,
                            ),
                          ),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle theme color selection
                        },
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Security Section
                    _buildSectionHeader('Security', isSmallScreen),
                    const SizedBox(height: 12),
                    _buildSettingsCard(colorScheme, [
                      _buildSettingItem(
                        context: context,
                        icon: Icons.fingerprint_outlined,
                        title: 'Biometric Unlock',
                        subtitle: 'Use Face ID or Touch ID',
                        trailing: Switch(
                          value: biometricUnlock,
                          onChanged: (val) {
                            setState(() {
                              biometricUnlock = val;
                            });
                          },
                          activeThumbColor: colorScheme.primary,
                        ),
                        isSmallScreen: isSmallScreen,
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.lock_outline,
                        title: 'Auto Lock',
                        subtitle: 'Lock app when inactive',
                        trailing: Switch(
                          value: autoLock,
                          onChanged: (val) {
                            setState(() {
                              autoLock = val;
                            });
                          },
                          activeThumbColor: colorScheme.primary,
                        ),
                        isSmallScreen: isSmallScreen,
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.cloud_upload_outlined,
                        title: 'Cloud Backup',
                        subtitle: 'Keep your codes safe and synced',
                        trailing: Switch(
                          value: cloudBackup,
                          onChanged: (val) {
                            setState(() {
                              cloudBackup = val;
                            });
                          },
                          activeThumbColor: colorScheme.primary,
                        ),
                        isSmallScreen: isSmallScreen,
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.security_outlined,
                        title: 'Device Management',
                        subtitle: 'Manage trusted devices',
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: isSmallScreen ? 16 : 18,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle device management
                        },
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Preferences Section
                    _buildSectionHeader('Preferences', isSmallScreen),
                    const SizedBox(height: 12),
                    _buildSettingsCard(colorScheme, [
                      _buildSettingItem(
                        context: context,
                        icon: Icons.vibration_outlined,
                        title: 'Haptic Feedback',
                        subtitle: 'Vibrate on interactions',
                        trailing: Switch(
                          value: hapticFeedback,
                          onChanged: (val) {
                            setState(() {
                              hapticFeedback = val;
                            });
                          },
                          activeThumbColor: colorScheme.primary,
                        ),
                        isSmallScreen: isSmallScreen,
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.notifications_outlined,
                        title: 'Notifications',
                        subtitle: 'Code expiration alerts',
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: isSmallScreen ? 16 : 18,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle notifications
                        },
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Support Section
                    _buildSectionHeader('Support', isSmallScreen),
                    const SizedBox(height: 12),
                    _buildSettingsCard(colorScheme, [
                      _buildSettingItem(
                        context: context,
                        icon: Icons.help_outline_rounded,
                        title: 'Help & Support',
                        subtitle: 'Get help with the app',
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: isSmallScreen ? 16 : 18,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle help & support
                        },
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.feedback_outlined,
                        title: 'Send Feedback',
                        subtitle: 'Help us improve the app',
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: isSmallScreen ? 16 : 18,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle feedback
                        },
                      ),
                      _buildDivider(colorScheme),
                      _buildSettingItem(
                        context: context,
                        icon: Icons.info_outline_rounded,
                        title: 'About Authenticator',
                        subtitle: 'Version 1.0.0',
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: isSmallScreen ? 16 : 18,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                        isSmallScreen: isSmallScreen,
                        onTap: () {
                          // TODO: Handle about
                        },
                      ),
                    ]),

                    const SizedBox(height: 32),

                    // Sign Out Button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Handle sign out
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colorScheme.error,
                          side: BorderSide(
                            color: colorScheme.error.withValues(alpha: 0.3),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: isSmallScreen ? 14 : 16,
                          ),
                        ),
                        icon: Icon(
                          Icons.logout_rounded,
                          size: isSmallScreen ? 18 : 20,
                        ),
                        label: Text(
                          'Sign Out',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 15 : 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(ColorScheme colorScheme, bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: isSmallScreen ? 60 : 70,
            height: isSmallScreen ? 60 : 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.primary,
            ),
            child: Icon(
              Icons.person_rounded,
              size: isSmallScreen ? 30 : 35,
              color: colorScheme.onPrimary,
            ),
          ),
          SizedBox(width: isSmallScreen ? 16 : 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alex Smith',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 4 : 6),
                Text(
                  'alex.smth@email.com',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 15,
                    color: colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: isSmallScreen ? 8 : 12),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 12 : 16,
                    vertical: isSmallScreen ? 4 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Premium User',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 13,
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              color: colorScheme.primary,
              size: isSmallScreen ? 20 : 24,
            ),
            onPressed: () {
              // TODO: Handle edit profile
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: isSmallScreen ? 12 : 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(ColorScheme colorScheme, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    required bool isSmallScreen,
    VoidCallback? onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 16 : 20,
        vertical: isSmallScreen ? 8 : 12,
      ),
      leading: Container(
        width: isSmallScreen ? 40 : 44,
        height: isSmallScreen ? 40 : 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorScheme.primary.withValues(alpha: 0.1),
        ),
        child: Icon(
          icon,
          size: isSmallScreen ? 18 : 20,
          color: colorScheme.primary,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: isSmallScreen ? 15 : 16,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: isSmallScreen ? 13 : 14,
          color: colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        height: 1,
        color: colorScheme.onSurface.withValues(alpha: 0.1),
      ),
    );
  }
}
