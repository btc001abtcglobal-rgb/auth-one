import 'package:flutter/material.dart';

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Preferences'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Push Notifications',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _NotificationOption(
              title: 'Login Alerts',
              subtitle: 'Get notified for new login attempts',
              isEnabled: true,
            ),
            _NotificationOption(
              title: 'Security Warnings',
              subtitle: 'Receive security-related alerts',
              isEnabled: true,
            ),
            _NotificationOption(
              title: 'App Updates',
              subtitle: 'Notify about app updates',
              isEnabled: false,
            ),
            _NotificationOption(
              title: 'Backup Reminders',
              subtitle: 'Remind to backup your data',
              isEnabled: true,
            ),
            const SizedBox(height: 20),
            const Text(
              'Notification Sound',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              title: const Text('Default Sound'),
              subtitle: const Text('System default notification sound'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationOption extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool isEnabled;

  const _NotificationOption({
    required this.title,
    required this.subtitle,
    required this.isEnabled,
  });

  @override
  State<_NotificationOption> createState() => _NotificationOptionState();
}

class _NotificationOptionState extends State<_NotificationOption> {
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.isEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title),
      subtitle: Text(widget.subtitle),
      trailing: Switch(
        value: _isEnabled,
        onChanged: (value) {
          setState(() {
            _isEnabled = value;
          });
        },
        activeThumbColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
