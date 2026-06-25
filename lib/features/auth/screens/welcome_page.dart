import 'package:auth_one/features/auth/screens/login_screen.dart';
import 'package:flutter/material.dart';

class AuthenticatorWelcomePage extends StatelessWidget {
  const AuthenticatorWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header - More compact for small screens
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 12 : 16,
                vertical: isSmallScreen ? 8 : 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline,
                    color: colorScheme.primary,
                    size: isSmallScreen ? 24 : 28,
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
            ),

            // Main content
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 20 : 24,
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Hero Image with gradient overlay
                      Container(
                        width: isSmallScreen
                            ? size.width * 0.5
                            : isLargeScreen
                            ? size.width * 0.4
                            : size.width * 0.6,
                        height: isSmallScreen
                            ? size.width * 0.5
                            : isLargeScreen
                            ? size.width * 0.4
                            : size.width * 0.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: colorScheme.primary.withValues(alpha: 0.2),
                              blurRadius: 20,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: Image.network(
                                "https://lh3.googleusercontent.com/aida-public/AB6AXuC3MeIRZB_vdBJNBwJbGfO-AmIFOnZ51oc6ckHO3he6p8U9Hw7J6Puaq0U1vS61yHz1h24jOO-dOJLFT28YMHrce3_Y591GNgoV_bOff9fF1vX8s6_NS9XM39le_iUuFSw8k_xzmMzxL91jUOUF0en98_H-YmY_SGbb9Fwh279BW4NHmaLBrsoujaB43BDOBPAc5KZFQj_hxdMY64OWM-QtzRhBSlzidEmqlZi93Y854_kMKG28m5ZVCSSoKG47cSPIGA2cqZb9_eg",
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        decoration: BoxDecoration(
                                          color: colorScheme
                                              .surfaceContainerHighest,
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            value:
                                                loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                : null,
                                            color: colorScheme.primary,
                                          ),
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color:
                                          colorScheme.surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Icon(
                                      Icons.security,
                                      size: 60,
                                      color: colorScheme.primary,
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Gradient overlay
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    colorScheme.primary.withValues(alpha: 0.1),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: isSmallScreen ? 24 : 32),

                      // Title with responsive font size
                      Text(
                        'Secure your accounts',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmallScreen
                              ? 24
                              : isLargeScreen
                              ? 32
                              : 28,
                          fontWeight: FontWeight.w800,
                          color: colorScheme.onSurface,
                          height: 1.2,
                        ),
                      ),

                      SizedBox(height: isSmallScreen ? 8 : 12),

                      // Description with responsive font size and better line height
                      Text(
                        'Add your accounts to Authenticator to generate verification codes for an extra layer of security.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 16,
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                          height: 1.5,
                        ),
                      ),

                      // Additional features list
                      Padding(
                        padding: EdgeInsets.only(
                          top: isSmallScreen ? 20 : 32,
                          bottom: isSmallScreen ? 16 : 24,
                        ),
                        child: Column(
                          children: [
                            _FeatureItem(
                              icon: Icons.qr_code_scanner,
                              text: 'Quick setup with QR codes',
                              colorScheme: colorScheme,
                              isSmallScreen: isSmallScreen,
                            ),
                            SizedBox(height: isSmallScreen ? 12 : 16),
                            _FeatureItem(
                              icon: Icons.sync,
                              text: 'Automatic cloud backup',
                              colorScheme: colorScheme,
                              isSmallScreen: isSmallScreen,
                            ),
                            SizedBox(height: isSmallScreen ? 12 : 16),
                            _FeatureItem(
                              icon: Icons.phone_iphone,
                              text: 'Works across all your devices',
                              colorScheme: colorScheme,
                              isSmallScreen: isSmallScreen,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer button with better spacing
            Container(
              padding: EdgeInsets.fromLTRB(
                isSmallScreen ? 20 : 24,
                16,
                isSmallScreen ? 20 : 24,
                isSmallScreen ? 20 : 24,
              ),
              child: Column(
                children: [
                  // Get Started Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: EdgeInsets.symmetric(
                          vertical: isSmallScreen ? 14 : 16,
                          horizontal: 24,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                        shadowColor: colorScheme.primary.withValues(alpha: 0.3),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const AuthenticatorLoginPage(),
                          ),
                        );
                      },

                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 15 : 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // Optional: Add a secondary button for existing users
                  TextButton(
                    onPressed: () {
                      // TODO: Handle sign in for existing users
                    },
                    child: Text(
                      'I already have an account',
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
          ],
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final ColorScheme colorScheme;
  final bool isSmallScreen;

  const _FeatureItem({
    required this.icon,
    required this.text,
    required this.colorScheme,
    required this.isSmallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: isSmallScreen ? 16 : 18,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: isSmallScreen ? 14 : 15,
              color: colorScheme.onSurface.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
