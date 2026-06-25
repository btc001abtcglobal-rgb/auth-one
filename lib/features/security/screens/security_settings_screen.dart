import 'package:flutter/material.dart';

class SecuritySettingsScreen extends StatelessWidget {
  const SecuritySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SecurityOption(
              title: 'Two-Factor Authentication',
              subtitle: 'Add an extra layer of security',
              icon: Icons.security,
              isEnabled: true,
              onChanged: (value) {},
            ),
            _SecurityOption(
              title: 'Biometric Authentication',
              subtitle: 'Use fingerprint or face ID',
              icon: Icons.fingerprint,
              isEnabled: false,
              onChanged: (value) {},
            ),
            _SecurityOption(
              title: 'Auto-Lock',
              subtitle: 'Lock app after 5 minutes of inactivity',
              icon: Icons.lock_clock,
              isEnabled: true,
              onChanged: (value) {},
            ),
            _SecurityOption(
              title: 'App PIN',
              subtitle: 'Require PIN to open the app',
              icon: Icons.pin,
              isEnabled: false,
              onChanged: (value) {},
            ),
            const SizedBox(height: 20),
            const Text(
              'Security Level',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Your security settings are strong',
                      style: TextStyle(fontWeight: FontWeight.w500),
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

class _SecurityOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isEnabled;
  final Function(bool) onChanged;

  const _SecurityOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: isEnabled,
        onChanged: onChanged,
        activeThumbColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
