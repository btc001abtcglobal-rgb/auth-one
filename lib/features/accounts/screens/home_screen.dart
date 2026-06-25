// ignore_for_file: unused_element
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/totp_account.dart';
import '../providers/account_provider.dart';
// import 'add_screen.dart';
// import '../../profile/screens/notify_screen.dart';
import '../../settings/screens/setting.dart';
import '../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../core/constants/app_colors.dart';
import '../../security/screens/security_settings_screen.dart';
import '../../settings/screens/notification_preferences_screen.dart';
import '../../settings/screens/backup_restore_screen.dart';
import '../../profile/screens/help_support_screen.dart';
import '../../profile/screens/about_screen.dart';

class AuthenticatorHomePage extends StatefulWidget {
  const AuthenticatorHomePage({super.key});

  @override
  State<AuthenticatorHomePage> createState() => _AuthenticatorHomePageState();
}

class _AuthenticatorHomePageState extends State<AuthenticatorHomePage> {
  int _currentIndex = 0; // Default to Accounts
  int _selectedAccountIndex = 0; // The primary account selected in the new UI

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true, // Important for floating nav bar
      body: _buildCurrentScreen(),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  // Build the current screen based on selected index
  Widget _buildCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        return _buildAuthenticatorScreen(); // Accounts
      case 1:
        return _buildMFAScreen();
      case 2:
        return const AuthenticatorSettingsPage();
      /*
      case 0:
        return _buildPublicScreen();
      case 1:
        return _buildBusinessScreen();
      case 2:
        return _buildAIScreen();
      case 3:
        return _buildMFAScreen();
      case 4:
        return _buildProfileScreen();
      */
      default:
        return _buildAuthenticatorScreen();
    }
  }

  // Public Screen
  Widget _buildPublicScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Public'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.public, size: 64, color: Colors.blue),
            SizedBox(height: 16),
            Text(
              'Public Accounts',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Manage your public authentication accounts',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Business Screen
  Widget _buildBusinessScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Business'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.business, size: 64, color: Colors.green),
            SizedBox(height: 16),
            Text(
              'Business Accounts',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Manage your business authentication accounts',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AI Screen (Main Authenticator Screen)
  Widget _buildAIScreen() {
    return _buildAuthenticatorScreen();
  }

  // MFA Screen
  Widget _buildMFAScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MFA Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, size: 64, color: Colors.orange),
            SizedBox(height: 16),
            Text(
              'Multi-Factor Authentication',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Manage your multi-factor authentication settings and security preferences',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  // Authenticator Screen (Main screen)
  Widget _buildAuthenticatorScreen() {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return Consumer<AccountProvider>(
      builder: (context, accountProvider, _) {
        final accounts = accountProvider.accounts;
        final isLoading = accountProvider.isLoading;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Header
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Authenticator',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colorScheme.primary.withValues(alpha: 0.1),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.notifications_outlined,
                            color: colorScheme.primary,
                            size: isSmallScreen ? 20 : 24,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PushApprovalPage(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Stats
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 20 : 24,
                    vertical: isSmallScreen ? 16 : 20,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.05),
                    border: Border(
                      bottom: BorderSide(
                        color: colorScheme.onSurface.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                        value: accounts.length.toString(),
                        label: 'Accounts',
                        colorScheme: colorScheme,
                        isSmallScreen: isSmallScreen,
                      ),
                      _StatItem(
                        value: '30s',
                        label: 'Refresh',
                        colorScheme: colorScheme,
                        isSmallScreen: isSmallScreen,
                      ),
                      _StatItem(
                        value: '100%',
                        label: 'Secure',
                        colorScheme: colorScheme,
                        isSmallScreen: isSmallScreen,
                      ),
                    ],
                  ),
                ),

                // Accounts List
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : accounts.isEmpty
                      ? _buildEmptyState(colorScheme, isSmallScreen)
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 16 : 20,
                            vertical: 16,
                          ),
                          itemCount: accounts.length,
                          itemBuilder: (context, index) {
                            final account = accounts[index];
                            final code = accountProvider.generateOTP(account);
                            final remaining = accountProvider
                                .getRemainingSeconds(account);
                            final progress = accountProvider.getProgress(
                              account,
                            );

                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: isSmallScreen ? 12 : 16,
                              ),
                              child: _buildAccountCard(
                                account: account,
                                code: code,
                                remaining: remaining,
                                progress: progress,
                                colorScheme: colorScheme,
                                isSmallScreen: isSmallScreen,
                                onCopy: () => _copyToClipboard(code),
                                onDelete: () =>
                                    _deleteAccount(accountProvider, account.id),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),

          // FAB
          floatingActionButton: Container(
            margin: EdgeInsets.only(
              bottom: isSmallScreen ? 16 : 20,
              right: isSmallScreen ? 16 : 20,
            ),
            child: FloatingActionButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddAccountPage(),
                  ),
                );
                if (result == true) {
                  accountProvider.loadAccounts();
                }
              },
              backgroundColor: colorScheme.primary,
              foregroundColor: Colors.white,
              elevation: 6,
              child: const Icon(Icons.add, size: 28),
            ),
          ),
        );
      },
    );
  }
  */

  // Authenticator Screen (Main screen) - NEW Zoho Style layout
  Widget _buildAuthenticatorScreen() {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return Consumer<AccountProvider>(
      builder: (context, accountProvider, _) {
        final accounts = accountProvider.accounts;
        final isLoading = accountProvider.isLoading;

        if (_selectedAccountIndex >= accounts.length && accounts.isNotEmpty) {
          _selectedAccountIndex = 0;
        }

        return Scaffold(
          backgroundColor: const Color(
            0xFFF4F6FB,
          ), // Light background for contrast
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                // Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 24,
                      right: 24,
                      top: 16,
                      bottom: 24,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Accounts',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.search,
                                color: Colors.black87,
                                size: 28,
                              ),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.more_vert,
                                color: Colors.black87,
                                size: 28,
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Main Content
                if (isLoading)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (accounts.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: _buildEmptyState(colorScheme, isSmallScreen),
                    ),
                  )
                else
                  SliverToBoxAdapter(
                    child: _buildRedesignedAccounts(
                      accounts,
                      colorScheme,
                      context,
                      accountProvider,
                    ),
                  ),

                // Padding for Bottom Nav Bar
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
          floatingActionButton: accounts.isEmpty
              ? FloatingActionButton.extended(
                  onPressed: () =>
                      _showAddAccountSheet(context, accountProvider),
                  backgroundColor: colorScheme.primary,
                  foregroundColor: Colors.white,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Account'),
                )
              : null,
        );
      },
    );
  }

  Widget _buildRedesignedAccounts(
    List<TOTPAccount> accounts,
    ColorScheme colorScheme,
    BuildContext context,
    AccountProvider accountProvider,
  ) {
    if (accounts.isEmpty) return const SizedBox.shrink();
    if (_selectedAccountIndex >= accounts.length) _selectedAccountIndex = 0;

    final primaryAccount = accounts[_selectedAccountIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Primary Gradient Card
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6B7FD7),
                  Color(0xFF4A5FC1),
                ], // Beautiful soft blue-purple gradient
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4A5FC1).withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar, Name, Email
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20.0,
                    right: 20.0,
                    top: 20.0,
                    bottom: 16.0,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: const NetworkImage(
                            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', // Premium style male portrait
                          ),
                          child: null,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    primaryAccount.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (primaryAccount.issuer != null) ...[
                                  const SizedBox(width: 10),
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(
                                          alpha: 0.2,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: Colors.white.withValues(
                                            alpha: 0.3,
                                          ),
                                          width: 0.5,
                                        ),
                                      ),
                                      child: Text(
                                        primaryAccount.issuer!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.5,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              primaryAccount.email,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Divider
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Divider(
                    color: Colors.white.withValues(alpha: 0.3),
                    height: 1,
                  ),
                ),

                // MFA Options
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20.0,
                    right: 20.0,
                    top: 18.0,
                    bottom: 24.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'MFA Mode ( Primary Device )',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Icon(
                            Icons.edit,
                            color: Colors.white.withValues(alpha: 0.9),
                            size: 16,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildMFARow(Icons.lock_open_rounded, 'Passwordless'),
                      const SizedBox(height: 16),
                      _buildMFARow(Icons.fingerprint_rounded, 'Touch ID'),
                      const SizedBox(height: 16),
                      _buildMFARow(
                        Icons.notifications_active_rounded,
                        'Push Notification',
                      ),
                    ],
                  ),
                ),

                // Sign in another way overlay
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(28),
                      bottomRight: Radius.circular(28),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign in another way',
                        style: TextStyle(
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: colorScheme.onSurface.withValues(alpha: 0.7),
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16), // Overlapping visual slightly
        // OTHER ACCOUNTS section
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OTHER ACCOUNTS',
                style: TextStyle(
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...List.generate(accounts.length, (index) {
                      if (index == _selectedAccountIndex) {
                        return const SizedBox.shrink();
                      }
                      final acc = accounts[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedAccountIndex = index;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                            right: 8,
                          ), // Just slightly separated is fine, or negative for overlap
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: acc.name == 'Hari'
                                ? Colors.grey[200]
                                : _getAvatarColor(index, isBackground: true),
                            backgroundImage: acc.name == 'Hari'
                                ? const NetworkImage(
                                    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
                                  )
                                : null,
                            child: acc.name != 'Hari'
                                ? Text(
                                    (acc.issuer ?? acc.name)[0].toUpperCase(),
                                    style: TextStyle(
                                      color: _getAvatarColor(
                                        index,
                                        isBackground: false,
                                      ),
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      );
                    }).where((widget) => widget is! SizedBox),
                    const SizedBox(width: 16),

                    // Separator
                    Container(
                      height: 30,
                      width: 1,
                      color: colorScheme.onSurface.withValues(alpha: 0.1),
                    ),
                    const SizedBox(width: 16),

                    // Add Button
                    GestureDetector(
                      onTap: () =>
                          _showAddAccountSheet(context, accountProvider),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFE8EAF6),
                        ),
                        child: const Icon(Icons.add, color: Color(0xFF3F51B5)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMFARow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.amber, size: 24), // Yellow icon
        const SizedBox(width: 16),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getAvatarColor(int index, {required bool isBackground}) {
    // Colors matching the screenshot: Coral Red, Soft Pink, Soft Purple, Lighter Purple
    final backgrounds = [
      const Color(0xFFFFD6D6), // Coral Pink
      const Color(0xFFF8BBD0), // Pink
      const Color(0xFFE1BEE7), // Purple
      const Color(0xFFD1C4E9), // Light Deep Purple
    ];
    final texts = [
      const Color(0xFFD32F2F), // Dark Red
      const Color(0xFFC2185B), // Dark Pink
      const Color(0xFF7B1FA2), // Dark Purple
      const Color(0xFF512DA8), // Dark Deep Purple
    ];

    // Adjust index to skip Hari if it's the primary (index 0 usually, but we want a consistent sequence for the rest)
    final colorIndex = index % backgrounds.length;
    return isBackground ? backgrounds[colorIndex] : texts[colorIndex];
  }

  void _showAddAccountSheet(
    BuildContext context,
    AccountProvider accountProvider,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 16),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Text(
                  'Add Account',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.withValues(alpha: 0.1),
                  child: const Icon(Icons.person, color: Colors.blue),
                ),
                title: const Text('Personal Account'),
                subtitle: const Text('Add Hari (hari@gmail.com)'),
                onTap: () async {
                  final dummyAccount = TOTPAccount(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: 'Hari',
                    email: 'hari@gmail.com',
                    secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
                    issuer: 'Personal Account',
                  );
                  await accountProvider.addAccount(dummyAccount);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.orange.withValues(alpha: 0.1),
                  child: const Icon(Icons.business, color: Colors.orange),
                ),
                title: const Text('Business Account'),
                subtitle: const Text('For work and organization services'),
                onTap: () async {
                  final dummyAccount = TOTPAccount(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: 'Zoho Books',
                    email: 'admin@company.com',
                    secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
                    issuer: 'Business Account',
                  );
                  await accountProvider.addAccount(dummyAccount);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green.withValues(alpha: 0.1),
                  child: const Icon(Icons.child_care, color: Colors.green),
                ),
                title: const Text('Child Account'),
                subtitle: const Text('Managed account for dependents'),
                onTap: () async {
                  final dummyAccount = TOTPAccount(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: 'Zoho Learn',
                    email: 'child@family.com',
                    secret: 'JBSWY3DPEHPK3PXP', // Dummy valid Base32 secret
                    issuer: 'Child Account',
                  );
                  await accountProvider.addAccount(dummyAccount);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  // Profile Screen
  Widget _buildProfileScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: const Icon(
                      Icons.person,
                      size: 30,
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
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'user@example.com',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.edit,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: () {
                      // Edit profile
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Profile Options
            Expanded(
              child: ListView(
                children: [
                  _ProfileOption(
                    icon: Icons.security,
                    title: 'Security Settings',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SecuritySettingsScreen(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.notifications,
                    title: 'Notification Preferences',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const NotificationPreferencesScreen(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.backup,
                    title: 'Backup & Restore',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BackupRestoreScreen(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.help,
                    title: 'Help & Support',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HelpSupportScreen(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.info,
                    title: 'Settings',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const AuthenticatorSettingsPage(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.info,
                    title: 'About',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutScreen(),
                        ),
                      );
                    },
                  ),
                  _ProfileOption(
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                    isLogout: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper: Empty state widget
  Widget _buildEmptyState(ColorScheme colorScheme, bool isSmallScreen) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.qr_code_scanner,
            size: 80,
            color: colorScheme.primary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 24),
          Text(
            'No Accounts Yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to add your first account',
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Helper: Build account card with OTP code
  Widget _buildAccountCard({
    required account,
    required String code,
    required int remaining,
    required double progress,
    required ColorScheme colorScheme,
    required bool isSmallScreen,
    required VoidCallback onCopy,
    required VoidCallback onDelete,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onCopy,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Name and delete button
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            account.issuer ?? account.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            account.email,
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.delete_outline,
                        color: Colors.red.withValues(alpha: 0.7),
                      ),
                      onPressed: onDelete,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // OTP Code
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Code display
                    Row(
                      children: [
                        Text(
                          code.substring(0, 3),
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                            letterSpacing: 4,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          code.substring(3),
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                            letterSpacing: 4,
                          ),
                        ),
                      ],
                    ),

                    // Copy button
                    IconButton(
                      icon: Icon(Icons.copy, color: colorScheme.primary),
                      onPressed: onCopy,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Progress bar and timer
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            remaining < 10 ? Colors.red : colorScheme.primary,
                          ),
                          minHeight: 6,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${remaining}s',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: remaining < 10
                            ? Colors.red
                            : colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper: Copy to clipboard
  void _copyToClipboard(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Code $code copied to clipboard'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Helper: Delete account with confirmation
  void _deleteAccount(AccountProvider provider, String accountId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete this account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.deleteAccount(accountId);
              if (success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Account deleted'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Perform logout logic here
                Navigator.of(context).pop();
                // TODO: Implement logout functionality
              },
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isLogout;

  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: isLogout ? Colors.red : Theme.of(context).colorScheme.primary,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isLogout
              ? Colors.red
              : Theme.of(context).colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: isLogout
            ? Colors.red
            : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
      ),
      onTap: onTap,
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final ColorScheme colorScheme;
  final bool isSmallScreen;

  const _StatItem({
    required this.value,
    required this.label,
    required this.colorScheme,
    required this.isSmallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: isSmallScreen ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmallScreen ? 12 : 13,
            color: colorScheme.onSurface.withValues(alpha: 0.6),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
