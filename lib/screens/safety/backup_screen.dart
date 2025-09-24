import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_button.dart';

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _isBackingUp = false;
  bool _isRestoring = false;
  String _backupFrequency = 'Daily';
  List<BackupRecord> _backupHistory = [];
  double _storageUsed = 0.0; // in MB
  double _totalStorage = 1000.0; // in MB

  @override
  void initState() {
    super.initState();
    _loadBackupData();
  }

  void _loadBackupData() {
    // Simulate loading backup data
    setState(() {
      _backupHistory = [
        BackupRecord(
          id: '1',
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          size: 45.2,
          status: 'Success',
          type: 'Automatic',
        ),
        BackupRecord(
          id: '2',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          size: 43.8,
          status: 'Success',
          type: 'Automatic',
        ),
        BackupRecord(
          id: '3',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          size: 42.1,
          status: 'Success',
          type: 'Manual',
        ),
        BackupRecord(
          id: '4',
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          size: 41.5,
          status: 'Failed',
          type: 'Automatic',
        ),
      ];
      _storageUsed = 156.7;
    });
  }

  Future<void> _createBackup() async {
    setState(() {
      _isBackingUp = true;
    });

    // Simulate backup process
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isBackingUp = false;
      _backupHistory.insert(0, BackupRecord(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        timestamp: DateTime.now(),
        size: 46.8,
        status: 'Success',
        type: 'Manual',
      ));
      _storageUsed += 46.8;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backup created successfully'),
          backgroundColor: AppTheme.successGreen,
        ),
      );
    }
  }

  Future<void> _restoreBackup(BackupRecord backup) async {
    setState(() {
      _isRestoring = true;
    });

    // Simulate restore process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRestoring = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backup restored successfully'),
          backgroundColor: AppTheme.successGreen,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('Data Backup'),
        backgroundColor: AppTheme.backgroundWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Storage Overview
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.backup,
                          color: AppTheme.primaryBlue,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Storage Usage',
                              style: AppTheme.heading3,
                            ),
                            Text(
                              '${_storageUsed.toStringAsFixed(1)} MB / ${_totalStorage.toStringAsFixed(0)} MB',
                              style: AppTheme.bodyMedium.copyWith(
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: _storageUsed / _totalStorage,
                    backgroundColor: AppTheme.textLight.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Backup Actions
            Text(
              'Backup Actions',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: _isBackingUp ? 'Creating Backup...' : 'Create Backup',
                    onPressed: _isBackingUp ? null : _createBackup,
                    isLoading: _isBackingUp,
                    backgroundColor: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Restore',
                    onPressed: _backupHistory.isNotEmpty ? () => _showRestoreOptions() : null,
                    backgroundColor: AppTheme.accentAqua,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Backup Settings
            Text(
              'Backup Settings',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.cardDecoration,
              child: Column(
                children: [
                  _buildSettingRow(
                    'Backup Frequency',
                    _backupFrequency,
                    Icons.schedule,
                    () => _showFrequencyOptions(),
                  ),
                  const Divider(),
                  _buildSettingRow(
                    'Auto Backup',
                    'Enabled',
                    Icons.autorenew,
                    () {},
                  ),
                  const Divider(),
                  _buildSettingRow(
                    'Cloud Storage',
                    'Google Drive',
                    Icons.cloud,
                    () {},
                  ),
                  const Divider(),
                  _buildSettingRow(
                    'Encryption',
                    'AES-256',
                    Icons.security,
                    () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Backup History
            Text(
              'Backup History',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 16),

            if (_backupHistory.isEmpty)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    Icon(
                      Icons.history,
                      size: 64,
                      color: AppTheme.textLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No Backup History',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create your first backup to see history here',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textLight,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else
              ..._backupHistory.map((backup) => _buildBackupCard(backup)),

            const SizedBox(height: 24),

            // Backup Information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.accentAqua.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.accentAqua.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppTheme.accentAqua,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Backup Information',
                        style: AppTheme.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.accentAqua,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your health data is automatically backed up to secure cloud storage. Backups include your health records, AI consultations, medication schedules, and emergency contacts.',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.accentAqua,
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

  Widget _buildSettingRow(
    String title,
    String value,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppTheme.primaryBlue,
              size: 20,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTheme.bodyMedium,
              ),
            ),
            Text(
              value,
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.textLight,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.textLight,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackupCard(BackupRecord backup) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getStatusColor(backup.status).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getStatusIcon(backup.status),
              color: _getStatusColor(backup.status),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${backup.type} Backup',
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _formatDateTime(backup.timestamp),
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
                Text(
                  '${backup.size.toStringAsFixed(1)} MB',
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(backup.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  backup.status,
                  style: AppTheme.bodySmall.copyWith(
                    color: _getStatusColor(backup.status),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (backup.status == 'Success') ...[
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => _restoreBackup(backup),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.accentAqua.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Restore',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.accentAqua,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  void _showFrequencyOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Backup Frequency',
              style: AppTheme.heading3,
            ),
            const SizedBox(height: 20),
            ...['Hourly', 'Daily', 'Weekly', 'Monthly'].map((frequency) => ListTile(
              title: Text(frequency),
              trailing: _backupFrequency == frequency
                  ? const Icon(Icons.check, color: AppTheme.primaryBlue)
                  : null,
              onTap: () {
                setState(() {
                  _backupFrequency = frequency;
                });
                Navigator.of(context).pop();
              },
            )),
          ],
        ),
      ),
    );
  }

  void _showRestoreOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Backup to Restore',
              style: AppTheme.heading3,
            ),
            const SizedBox(height: 20),
            ..._backupHistory
                .where((backup) => backup.status == 'Success')
                .map((backup) => ListTile(
              title: Text('${backup.type} Backup'),
              subtitle: Text(_formatDateTime(backup.timestamp)),
              trailing: Text('${backup.size.toStringAsFixed(1)} MB'),
              onTap: () {
                Navigator.of(context).pop();
                _restoreBackup(backup);
              },
            )),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Success':
        return AppTheme.successGreen;
      case 'Failed':
        return AppTheme.warningRed;
      case 'In Progress':
        return AppTheme.primaryBlue;
      default:
        return AppTheme.textLight;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Success':
        return Icons.check_circle;
      case 'Failed':
        return Icons.error;
      case 'In Progress':
        return Icons.sync;
      default:
        return Icons.help;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }
}

class BackupRecord {
  final String id;
  final DateTime timestamp;
  final double size;
  final String status;
  final String type;

  BackupRecord({
    required this.id,
    required this.timestamp,
    required this.size,
    required this.status,
    required this.type,
  });
}
