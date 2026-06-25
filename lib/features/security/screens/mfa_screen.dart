import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MFAScreen extends StatefulWidget {
  const MFAScreen({super.key});

  @override
  State<MFAScreen> createState() => _MFAScreenState();
}

class _MFAScreenState extends State<MFAScreen> {
  bool _isBiometricEnabled = false;
  bool _isBackupCodesEnabled = true;
  bool _isSMSEnabled = false;
  bool _isEmailEnabled = true;
  bool _isAuthenticatorEnabled = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;
    final isLargeScreen = size.width > 600;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isSmallScreen, isLargeScreen, colorScheme),

            // Security Status Card
            _buildSecurityStatusCard(isSmallScreen, colorScheme),

            // MFA Options List
            Expanded(child: _buildMFAOptionsList(isSmallScreen, colorScheme)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    bool isSmallScreen,
    bool isLargeScreen,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen
            ? 20
            : isLargeScreen
            ? 32
            : 24,
        vertical: isSmallScreen ? 16 : 20,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withValues(alpha: 0.1),
            colorScheme.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              size: isSmallScreen ? 20 : 22,
            ),
            onPressed: () => Navigator.of(context).pop(),
            color: colorScheme.onSurface,
          ),
          const SizedBox(width: 8),
          Text(
            'Multi-Factor Authentication',
            style: TextStyle(
              fontSize: isSmallScreen
                  ? 18
                  : isLargeScreen
                  ? 24
                  : 20,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityStatusCard(bool isSmallScreen, ColorScheme colorScheme) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 20 : 24,
        vertical: isSmallScreen ? 16 : 20,
      ),
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              colorScheme.primary.withValues(alpha: 0.05),
              colorScheme.primary.withValues(alpha: 0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.2),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colorScheme.primary.withValues(alpha: 0.1),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.security_rounded,
                color: colorScheme.primary,
                size: isSmallScreen ? 24 : 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Security Status: Excellent',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 16 : 18,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your account is protected with multiple security layers',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 13,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMFAOptionsList(bool isSmallScreen, ColorScheme colorScheme) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 20),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Authentication Methods',
              style: TextStyle(
                fontSize: isSmallScreen ? 16 : 18,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          ),

          // Biometric Authentication
          _buildMFACard(
            icon: Icons.fingerprint_rounded,
            title: 'Biometric Authentication',
            subtitle: 'Use fingerprint or face recognition',
            isEnabled: _isBiometricEnabled,
            onChanged: (value) => setState(() => _isBiometricEnabled = value),
            color: Colors.purple,
            isSmallScreen: isSmallScreen,
          ),

          // Authenticator App
          _buildMFACard(
            icon: Icons.mobile_friendly_rounded,
            title: 'Authenticator App',
            subtitle: 'Use this app for verification codes',
            isEnabled: _isAuthenticatorEnabled,
            onChanged: (value) =>
                setState(() => _isAuthenticatorEnabled = value),
            color: Colors.blue,
            isSmallScreen: isSmallScreen,
            isRecommended: true,
          ),

          // SMS Verification
          _buildMFACard(
            icon: Icons.sms_rounded,
            title: 'SMS Verification',
            subtitle: 'Receive codes via text message',
            isEnabled: _isSMSEnabled,
            onChanged: (value) => setState(() => _isSMSEnabled = value),
            color: Colors.green,
            isSmallScreen: isSmallScreen,
          ),

          // Email Verification
          _buildMFACard(
            icon: Icons.email_rounded,
            title: 'Email Verification',
            subtitle: 'Receive codes via email',
            isEnabled: _isEmailEnabled,
            onChanged: (value) => setState(() => _isEmailEnabled = value),
            color: Colors.orange,
            isSmallScreen: isSmallScreen,
          ),

          // Backup Codes
          _buildMFACard(
            icon: Icons.backup_rounded,
            title: 'Backup Codes',
            subtitle: 'One-time use emergency codes',
            isEnabled: _isBackupCodesEnabled,
            onChanged: (value) => setState(() => _isBackupCodesEnabled = value),
            color: Colors.red,
            isSmallScreen: isSmallScreen,
            showActionButton: true,
            onActionPressed: _showBackupCodes,
          ),

          // Security Tips Section
          _buildSecurityTipsSection(isSmallScreen, colorScheme),

          // Advanced Settings
          _buildAdvancedSettingsSection(isSmallScreen, colorScheme),
        ],
      ),
    );
  }

  Widget _buildMFACard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isEnabled,
    required Function(bool) onChanged,
    required Color color,
    required bool isSmallScreen,
    bool isRecommended = false,
    bool showActionButton = false,
    VoidCallback? onActionPressed,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              colorScheme.surface,
              colorScheme.surface.withValues(alpha: 0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: isEnabled
                ? color.withValues(alpha: 0.3)
                : colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.1),
                      border: Border.all(
                        color: color.withValues(alpha: 0.3),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: color,
                      size: isSmallScreen ? 20 : 22,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Title and Subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 15 : 16,
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            if (isRecommended) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.green.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Text(
                                  'Recommended',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: isSmallScreen ? 12 : 13,
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Toggle Switch
                  Transform.scale(
                    scale: isSmallScreen ? 0.8 : 1.0,
                    child: Switch(
                      value: isEnabled,
                      onChanged: onChanged,
                      activeThumbColor: color,
                      activeTrackColor: color.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),

              // Action Button (for backup codes)
              if (showActionButton && isEnabled) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onActionPressed,
                    icon: Icon(
                      Icons.visibility_rounded,
                      size: isSmallScreen ? 16 : 18,
                    ),
                    label: Text(
                      'View Backup Codes',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: isSmallScreen ? 8 : 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: color.withValues(alpha: 0.5)),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecurityTipsSection(
    bool isSmallScreen,
    ColorScheme colorScheme,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(top: 24, bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Colors.blue.withValues(alpha: 0.05),
              Colors.blue.withValues(alpha: 0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb_rounded,
                  color: Colors.blue,
                  size: isSmallScreen ? 20 : 22,
                ),
                const SizedBox(width: 8),
                Text(
                  'Security Tips',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 16 : 18,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Enable at least two authentication methods',
              isSmallScreen,
            ),
            _buildTipItem(
              'Use biometric authentication for quick access',
              isSmallScreen,
            ),
            _buildTipItem(
              'Keep backup codes in a secure location',
              isSmallScreen,
            ),
            _buildTipItem(
              'Regularly review your security settings',
              isSmallScreen,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem(String text, bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_rounded,
            color: Colors.green,
            size: isSmallScreen ? 16 : 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isSmallScreen ? 12 : 13,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedSettingsSection(
    bool isSmallScreen,
    ColorScheme colorScheme,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              colorScheme.surface,
              colorScheme.surface.withValues(alpha: 0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Advanced Settings',
              style: TextStyle(
                fontSize: isSmallScreen ? 16 : 18,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            _buildAdvancedSettingItem(
              'Require MFA for all logins',
              'Always require multi-factor authentication',
              Icons.security_rounded,
              Colors.orange,
              isSmallScreen,
            ),
            _buildAdvancedSettingItem(
              'Trusted devices',
              'Manage devices that bypass MFA',
              Icons.devices_rounded,
              Colors.purple,
              isSmallScreen,
            ),
            _buildAdvancedSettingItem(
              'Recovery options',
              'Set up account recovery methods',
              Icons.help_rounded,
              Colors.red,
              isSmallScreen,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedSettingItem(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool isSmallScreen,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.1),
        ),
        child: Icon(icon, color: color, size: isSmallScreen ? 18 : 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: isSmallScreen ? 14 : 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: isSmallScreen ? 11 : 12,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: isSmallScreen ? 14 : 16,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
      ),
      onTap: () {
        // Handle advanced setting tap
      },
    );
  }

  void _showBackupCodes() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildBackupCodesSheet(),
    );
  }

  Widget _buildBackupCodesSheet() {
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Backup Codes',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 18 : 20,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    size: isSmallScreen ? 20 : 22,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Save these codes in a secure location. Each code can be used once.',
              style: TextStyle(
                color: colorScheme.onSurface.withValues(alpha: 0.6),
                fontSize: isSmallScreen ? 13 : 14,
              ),
            ),
            const SizedBox(height: 20),
            // Backup codes grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 8,
                childAspectRatio: 2.5,
              ),
              itemCount: 8,
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '${(index + 1).toString().padLeft(2, '0')} - ${_generateRandomCode()}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                        fontSize: isSmallScreen ? 12 : 13,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Copy to clipboard
                      Clipboard.setData(
                        const ClipboardData(text: 'Backup codes copied'),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Backup codes copied to clipboard',
                            style: TextStyle(color: colorScheme.onPrimary),
                          ),
                          backgroundColor: colorScheme.primary,
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Copy All'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Generate new codes
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Generate New'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _generateRandomCode() {
    final random = DateTime.now().millisecondsSinceEpoch;
    return (random % 1000000).toString().padLeft(6, '0');
  }
}
