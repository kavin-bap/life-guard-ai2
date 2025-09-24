import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_button.dart';

class DevicesScreen extends ConsumerStatefulWidget {
  const DevicesScreen({super.key});

  @override
  ConsumerState<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends ConsumerState<DevicesScreen> {
  List<HealthDevice> _connectedDevices = [];
  List<HealthDevice> _availableDevices = [];
  bool _isScanning = false;
  bool _fallDetectionEnabled = true;
  bool _movementAlertsEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadDevices();
  }

  void _loadDevices() {
    // Simulate loading devices
    setState(() {
      _connectedDevices = [
        HealthDevice(
          id: '1',
          name: 'Apple Watch Series 9',
          type: DeviceType.appleWatch,
          isConnected: true,
          batteryLevel: 85,
          lastSync: DateTime.now().subtract(const Duration(minutes: 15)),
        ),
        HealthDevice(
          id: '2',
          name: 'Fitbit Charge 5',
          type: DeviceType.fitbit,
          isConnected: true,
          batteryLevel: 92,
          lastSync: DateTime.now().subtract(const Duration(hours: 2)),
        ),
      ];

      _availableDevices = [
        HealthDevice(
          id: '3',
          name: 'Google Pixel Watch',
          type: DeviceType.googleFit,
          isConnected: false,
          batteryLevel: 0,
          lastSync: null,
        ),
        HealthDevice(
          id: '4',
          name: 'Samsung Galaxy Watch 6',
          type: DeviceType.samsung,
          isConnected: false,
          batteryLevel: 0,
          lastSync: null,
        ),
      ];
    });
  }

  Future<void> _scanForDevices() async {
    setState(() {
      _isScanning = true;
    });

    // Simulate scanning
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isScanning = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Scan completed. Found ${_availableDevices.length} available devices'),
          backgroundColor: AppTheme.primaryBlue,
        ),
      );
    }
  }

  void _connectDevice(HealthDevice device) {
    setState(() {
      device.isConnected = true;
      device.lastSync = DateTime.now();
      _connectedDevices.add(device);
      _availableDevices.remove(device);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connected to ${device.name}'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  void _disconnectDevice(HealthDevice device) {
    setState(() {
      device.isConnected = false;
      device.lastSync = null;
      _connectedDevices.remove(device);
      _availableDevices.add(device);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Disconnected from ${device.name}'),
        backgroundColor: AppTheme.warningRed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('Device Integration'),
        backgroundColor: AppTheme.backgroundWhite,
        actions: [
          IconButton(
            onPressed: _scanForDevices,
            icon: const Icon(Icons.bluetooth_searching),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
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
                          color: AppTheme.accentAqua.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.devices,
                          color: AppTheme.accentAqua,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Health Devices',
                              style: AppTheme.heading2,
                            ),
                            Text(
                              '${_connectedDevices.length} connected devices',
                              style: AppTheme.bodyMedium.copyWith(
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Safety Features
            Text(
              'Safety Features',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.cardDecoration,
              child: Column(
                children: [
                  _buildToggleRow(
                    'Fall Detection',
                    'Automatically detect falls and send alerts',
                    _fallDetectionEnabled,
                    Icons.warning,
                    AppTheme.warningRed,
                    (value) {
                      setState(() {
                        _fallDetectionEnabled = value;
                      });
                    },
                  ),
                  const Divider(),
                  _buildToggleRow(
                    'Movement Alerts',
                    'Monitor movement patterns and send alerts',
                    _movementAlertsEnabled,
                    Icons.directions_walk,
                    AppTheme.primaryBlue,
                    (value) {
                      setState(() {
                        _movementAlertsEnabled = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Connected Devices
            Text(
              'Connected Devices',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 16),

            if (_connectedDevices.isEmpty)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    Icon(
                      Icons.devices_other,
                      size: 64,
                      color: AppTheme.textLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No Devices Connected',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Connect your health devices to start monitoring',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textLight,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else
              ..._connectedDevices.map((device) => _buildDeviceCard(device, true)),

            const SizedBox(height: 24),

            // Available Devices
            if (_availableDevices.isNotEmpty) ...[
              Row(
                children: [
                  Text(
                    'Available Devices',
                    style: AppTheme.heading2,
                  ),
                  const Spacer(),
                  if (_isScanning)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                      ),
                    )
                  else
                    TextButton.icon(
                      onPressed: _scanForDevices,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Scan'),
                    ),
                ],
              ),
              const SizedBox(height: 16),

              ..._availableDevices.map((device) => _buildDeviceCard(device, false)),
            ],

            const SizedBox(height: 24),

            // Device Information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primaryBlue.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppTheme.primaryBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Device Integration',
                        style: AppTheme.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connect your health devices to automatically sync data and enable advanced safety features like fall detection and movement monitoring.',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.primaryBlue,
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

  Widget _buildToggleRow(
    String title,
    String subtitle,
    bool value,
    IconData icon,
    Color color,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(HealthDevice device, bool isConnected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getDeviceTypeColor(device.type).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getDeviceTypeIcon(device.type),
              color: _getDeviceTypeColor(device.type),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device.name,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _getDeviceTypeName(device.type),
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
                if (isConnected) ...[
                  Text(
                    'Battery: ${device.batteryLevel}%',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  if (device.lastSync != null)
                    Text(
                      'Last sync: ${_formatDateTime(device.lastSync!)}',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                ],
              ],
            ),
          ),
          if (isConnected)
            IconButton(
              onPressed: () => _disconnectDevice(device),
              icon: const Icon(
                Icons.bluetooth_connected,
                color: AppTheme.successGreen,
              ),
            )
          else
            CustomButton(
              text: 'Connect',
              onPressed: () => _connectDevice(device),
              backgroundColor: AppTheme.primaryBlue,
              width: 80,
              height: 36,
            ),
        ],
      ),
    );
  }

  Color _getDeviceTypeColor(DeviceType type) {
    switch (type) {
      case DeviceType.appleWatch:
        return Colors.black;
      case DeviceType.fitbit:
        return Colors.blue;
      case DeviceType.googleFit:
        return Colors.green;
      case DeviceType.samsung:
        return Colors.purple;
      default:
        return AppTheme.textLight;
    }
  }

  IconData _getDeviceTypeIcon(DeviceType type) {
    switch (type) {
      case DeviceType.appleWatch:
        return Icons.watch;
      case DeviceType.fitbit:
        return Icons.fitness_center;
      case DeviceType.googleFit:
        return Icons.android;
      case DeviceType.samsung:
        return Icons.watch;
      default:
        return Icons.devices;
    }
  }

  String _getDeviceTypeName(DeviceType type) {
    switch (type) {
      case DeviceType.appleWatch:
        return 'Apple Watch';
      case DeviceType.fitbit:
        return 'Fitbit';
      case DeviceType.googleFit:
        return 'Google Fit';
      case DeviceType.samsung:
        return 'Samsung Galaxy Watch';
      default:
        return 'Health Device';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}

class HealthDevice {
  final String id;
  final String name;
  final DeviceType type;
  bool isConnected;
  int batteryLevel;
  DateTime? lastSync;

  HealthDevice({
    required this.id,
    required this.name,
    required this.type,
    required this.isConnected,
    required this.batteryLevel,
    this.lastSync,
  });
}

enum DeviceType {
  appleWatch,
  fitbit,
  googleFit,
  samsung,
}
