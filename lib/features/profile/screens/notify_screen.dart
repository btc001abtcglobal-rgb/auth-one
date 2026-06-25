import 'package:flutter/material.dart';

class PushApprovalPage extends StatelessWidget {
  const PushApprovalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    final successColor = Color(0xFF22C55E);
    final dangerColor = Color(0xFFEF4444);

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
                  Row(
                    children: [
                      Icon(
                        Icons.security_rounded,
                        color: colorScheme.primary,
                        size: isSmallScreen ? 20 : 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Authenticator',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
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
                  horizontal: isSmallScreen ? 20 : 24,
                  vertical: isSmallScreen ? 24 : 32,
                ),
                child: Column(
                  children: [
                    // Security Icon with Animation
                    Container(
                      width: isSmallScreen ? 100 : 120,
                      height: isSmallScreen ? 100 : 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.2),
                          width: 3,
                        ),
                      ),
                      child: Icon(
                        Icons.security_rounded,
                        size: isSmallScreen ? 50 : 60,
                        color: colorScheme.primary,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Main Card
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(
                          color: colorScheme.onSurface.withValues(alpha: 0.1),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Title
                          Text(
                            'Login Request',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 24 : 28,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'A new sign-in attempt requires your approval',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 16,
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.7,
                              ),
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 32),

                          // Device Information Card
                          Container(
                            padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(
                                alpha: 0.03,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: colorScheme.primary.withValues(
                                  alpha: 0.1,
                                ),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Device
                                _buildInfoRow(
                                  icon: Icons.desktop_windows_rounded,
                                  title: 'Device',
                                  value: 'Chrome on Windows',
                                  colorScheme: colorScheme,
                                  isSmallScreen: isSmallScreen,
                                ),
                                SizedBox(height: isSmallScreen ? 12 : 16),
                                // Location
                                _buildInfoRow(
                                  icon: Icons.location_on_rounded,
                                  title: 'Location',
                                  value: 'Mountain View, CA (Approximate)',
                                  colorScheme: colorScheme,
                                  isSmallScreen: isSmallScreen,
                                ),
                                SizedBox(height: isSmallScreen ? 12 : 16),
                                // Time
                                _buildInfoRow(
                                  icon: Icons.access_time_rounded,
                                  title: 'Time',
                                  value: 'Just now',
                                  colorScheme: colorScheme,
                                  isSmallScreen: isSmallScreen,
                                ),
                                SizedBox(height: isSmallScreen ? 12 : 16),
                                // IP Address
                                _buildInfoRow(
                                  icon: Icons.language_rounded,
                                  title: 'IP Address',
                                  value: '192.168.1.1',
                                  colorScheme: colorScheme,
                                  isSmallScreen: isSmallScreen,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Security Tips
                          Container(
                            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(
                                alpha: 0.05,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: colorScheme.primary,
                                  size: isSmallScreen ? 18 : 20,
                                ),
                                SizedBox(width: isSmallScreen ? 12 : 16),
                                Expanded(
                                  child: Text(
                                    'Only approve if you recognize this device and location',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 13 : 14,
                                      color: colorScheme.onSurface.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Action Buttons
                    Column(
                      children: [
                        // Approve Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _showApprovalSuccess(
                                context,
                                colorScheme,
                                isSmallScreen,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: successColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                vertical: isSmallScreen ? 16 : 18,
                                horizontal: 24,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                              shadowColor: successColor.withValues(alpha: 0.3),
                            ),
                            icon: Icon(
                              Icons.check_rounded,
                              size: isSmallScreen ? 22 : 24,
                            ),
                            label: Text(
                              'Approve Login',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: isSmallScreen ? 12 : 16),
                        // Deny Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _showDenialSuccess(
                                context,
                                colorScheme,
                                isSmallScreen,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: dangerColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                vertical: isSmallScreen ? 16 : 18,
                                horizontal: 24,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                              shadowColor: dangerColor.withValues(alpha: 0.3),
                            ),
                            icon: Icon(
                              Icons.close_rounded,
                              size: isSmallScreen ? 22 : 24,
                            ),
                            label: Text(
                              'Deny Request',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Report Suspicious Activity
                    TextButton(
                      onPressed: () {
                        // TODO: Handle report suspicious activity
                      },
                      child: Text(
                        'Report Suspicious Activity',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 15,
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Footer
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: colorScheme.onSurface.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_user_rounded,
                    size: isSmallScreen ? 16 : 18,
                    color: colorScheme.primary,
                  ),
                  SizedBox(width: isSmallScreen ? 8 : 12),
                  Text(
                    'Your security is our priority',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 13,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                      fontWeight: FontWeight.w500,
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

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    required ColorScheme colorScheme,
    required bool isSmallScreen,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: isSmallScreen ? 36 : 40,
          height: isSmallScreen ? 36 : 40,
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
        SizedBox(width: isSmallScreen ? 12 : 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: isSmallScreen ? 13 : 14,
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: isSmallScreen ? 15 : 16,
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showApprovalSuccess(
    BuildContext context,
    ColorScheme colorScheme,
    bool isSmallScreen,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E).withValues(alpha: 0.1),
              ),
              child: Icon(
                Icons.check_rounded,
                size: 40,
                color: Color(0xFF22C55E),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Login Approved',
              style: TextStyle(
                fontSize: isSmallScreen ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'The login attempt has been successfully approved',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF22C55E),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }

  void _showDenialSuccess(
    BuildContext context,
    ColorScheme colorScheme,
    bool isSmallScreen,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEF4444).withValues(alpha: 0.1),
              ),
              child: Icon(
                Icons.block_rounded,
                size: 40,
                color: Color(0xFFEF4444),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Request Denied',
              style: TextStyle(
                fontSize: isSmallScreen ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'The login attempt has been blocked',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFEF4444),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}
