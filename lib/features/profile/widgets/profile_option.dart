import 'package:flutter/material.dart';

class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isSmallScreen;
  final bool isLogout;

  const ProfileOption({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.isSmallScreen,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isLogout
                ? Colors.red.withValues(alpha: 0.1)
                : colorScheme.primary.withValues(alpha: 0.1),
          ),
          child: Icon(
            icon,
            color: isLogout ? Colors.red : colorScheme.primary,
            size: isSmallScreen ? 20 : 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: isSmallScreen ? 15 : 16,
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : colorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: isSmallScreen ? 12 : 13,
            color: isLogout
                ? Colors.red.withValues(alpha: 0.7)
                : colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isLogout
                ? Colors.red.withValues(alpha: 0.1)
                : colorScheme.onSurface.withValues(alpha: 0.1),
          ),
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            size: isSmallScreen ? 14 : 16,
            color: isLogout
                ? Colors.red
                : colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }
}
