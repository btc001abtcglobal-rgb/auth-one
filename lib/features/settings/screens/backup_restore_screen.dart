import 'package:flutter/material.dart';

class BackupRestoreScreen extends StatelessWidget {
  const BackupRestoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Backup & Restore'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _BackupOption(
              icon: Icons.cloud_upload,
              title: 'Backup to Cloud',
              subtitle: 'Last backup: 2 days ago',
              onTap: () {},
              color: Colors.blue,
            ),
            _BackupOption(
              icon: Icons.cloud_download,
              title: 'Restore from Cloud',
              subtitle: 'Restore your data from cloud backup',
              onTap: () {},
              color: Colors.green,
            ),
            _BackupOption(
              icon: Icons.sd_storage,
              title: 'Local Backup',
              subtitle: 'Create a local backup file',
              onTap: () {},
              color: Colors.orange,
            ),
            _BackupOption(
              icon: Icons.history,
              title: 'Backup History',
              subtitle: 'View your backup history',
              onTap: () {},
              color: Colors.purple,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Backup Tips',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('• Backup regularly to avoid data loss'),
                  Text('• Store backups in multiple locations'),
                  Text('• Encrypt sensitive backup files'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackupOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color color;

  const _BackupOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
