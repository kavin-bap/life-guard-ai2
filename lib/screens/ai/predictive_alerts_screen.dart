import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_theme.dart';
import '../../models/alert_model.dart';

class PredictiveAlertsScreen extends ConsumerStatefulWidget {
  const PredictiveAlertsScreen({super.key});

  @override
  ConsumerState<PredictiveAlertsScreen> createState() => _PredictiveAlertsScreenState();
}

class _PredictiveAlertsScreenState extends ConsumerState<PredictiveAlertsScreen> {
  bool _isEnabled = true;
  List<HealthRisk> _healthRisks = [];

  @override
  void initState() {
    super.initState();
    _loadHealthRisks();
  }

  void _loadHealthRisks() {
    // Simulate loading health risks data
    setState(() {
      _healthRisks = [
        HealthRisk(
          type: 'Heart Disease',
          riskLevel: 0.3,
          trend: 'decreasing',
          lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        HealthRisk(
          type: 'Diabetes',
          riskLevel: 0.15,
          trend: 'stable',
          lastUpdated: DateTime.now().subtract(const Duration(hours: 4)),
        ),
        HealthRisk(
          type: 'Hypertension',
          riskLevel: 0.45,
          trend: 'increasing',
          lastUpdated: DateTime.now().subtract(const Duration(hours: 1)),
        ),
        HealthRisk(
          type: 'Obesity',
          riskLevel: 0.25,
          trend: 'decreasing',
          lastUpdated: DateTime.now().subtract(const Duration(hours: 6)),
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('Predictive Alerts'),
        backgroundColor: AppTheme.backgroundWhite,
        actions: [
          Switch(
            value: _isEnabled,
            onChanged: (value) {
              setState(() {
                _isEnabled = value;
              });
            },
            activeColor: AppTheme.primaryBlue,
          ),
          const SizedBox(width: 16),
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
                          Icons.trending_up,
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
                              'AI Health Predictions',
                              style: AppTheme.heading2,
                            ),
                            Text(
                              'Predictive alerts are ${_isEnabled ? 'enabled' : 'disabled'}',
                              style: AppTheme.bodyMedium.copyWith(
                                color: _isEnabled ? AppTheme.successGreen : AppTheme.textLight,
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

            // Risk Overview Chart
            if (_isEnabled) ...[
              Text(
                'Health Risk Overview',
                style: AppTheme.heading3,
              ),
              const SizedBox(height: 16),
              
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 1.0,
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            show: true,
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  if (value.toInt() < _healthRisks.length) {
                                    return Text(
                                      _healthRisks[value.toInt()].type,
                                      style: AppTheme.bodySmall,
                                    );
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  return Text(
                                    '${(value * 100).toInt()}%',
                                    style: AppTheme.bodySmall,
                                  );
                                },
                              ),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: _healthRisks.asMap().entries.map((entry) {
                            final index = entry.key;
                            final risk = entry.value;
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: risk.riskLevel,
                                  color: _getRiskColor(risk.riskLevel),
                                  width: 20,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(4),
                                    topRight: Radius.circular(4),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Risk Details
              Text(
                'Risk Details',
                style: AppTheme.heading3,
              ),
              const SizedBox(height: 16),

              ..._healthRisks.map((risk) => _buildRiskCard(risk)),

              const SizedBox(height: 24),

              // Recent Alerts
              Text(
                'Recent Alerts',
                style: AppTheme.heading3,
              ),
              const SizedBox(height: 16),

              _buildAlertCard(
                'Blood pressure spike detected',
                'Your blood pressure readings have been elevated for the past 3 hours',
                '2 hours ago',
                AlertType.bloodPressure,
                AlertStatus.active,
              ),

              const SizedBox(height: 12),

              _buildAlertCard(
                'Irregular heart rhythm',
                'AI detected an irregular pattern in your heart rate data',
                '5 hours ago',
                AlertType.heartRate,
                AlertStatus.resolved,
              ),

              const SizedBox(height: 12),

              _buildAlertCard(
                'Medication reminder',
                'Time to take your evening blood pressure medication',
                '1 day ago',
                AlertType.medication,
                AlertStatus.dismissed,
              ),
            ] else ...[
              // Disabled State
              Container(
                padding: const EdgeInsets.all(40),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    Icon(
                      Icons.notifications_off,
                      size: 64,
                      color: AppTheme.textLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Predictive Alerts Disabled',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enable predictive alerts to receive AI-powered health risk predictions and early warnings.',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textLight,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRiskCard(HealthRisk risk) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: _getRiskColor(risk.riskLevel),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  risk.type,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${(risk.riskLevel * 100).toInt()}% risk level',
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(
                _getTrendIcon(risk.trend),
                color: _getTrendColor(risk.trend),
                size: 20,
              ),
              Text(
                risk.trend,
                style: AppTheme.bodySmall.copyWith(
                  color: _getTrendColor(risk.trend),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(
    String title,
    String description,
    String time,
    AlertType type,
    AlertStatus status,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getAlertTypeColor(type).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getAlertTypeIcon(type),
              color: _getAlertTypeColor(type),
              size: 20,
            ),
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
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(status).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status.toString().split('.').last,
              style: AppTheme.bodySmall.copyWith(
                color: _getStatusColor(status),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRiskColor(double riskLevel) {
    if (riskLevel < 0.2) return AppTheme.successGreen;
    if (riskLevel < 0.4) return AppTheme.accentAqua;
    if (riskLevel < 0.6) return Colors.orange;
    return AppTheme.warningRed;
  }

  Color _getTrendColor(String trend) {
    switch (trend) {
      case 'increasing':
        return AppTheme.warningRed;
      case 'decreasing':
        return AppTheme.successGreen;
      default:
        return AppTheme.textLight;
    }
  }

  IconData _getTrendIcon(String trend) {
    switch (trend) {
      case 'increasing':
        return Icons.trending_up;
      case 'decreasing':
        return Icons.trending_down;
      default:
        return Icons.trending_flat;
    }
  }

  Color _getAlertTypeColor(AlertType type) {
    switch (type) {
      case AlertType.heartRate:
        return AppTheme.warningRed;
      case AlertType.bloodPressure:
        return AppTheme.primaryBlue;
      case AlertType.medication:
        return AppTheme.accentAqua;
      default:
        return AppTheme.textLight;
    }
  }

  IconData _getAlertTypeIcon(AlertType type) {
    switch (type) {
      case AlertType.heartRate:
        return Icons.favorite;
      case AlertType.bloodPressure:
        return Icons.monitor_heart;
      case AlertType.medication:
        return Icons.medication;
      default:
        return Icons.notifications;
    }
  }

  Color _getStatusColor(AlertStatus status) {
    switch (status) {
      case AlertStatus.active:
        return AppTheme.warningRed;
      case AlertStatus.resolved:
        return AppTheme.successGreen;
      case AlertStatus.dismissed:
        return AppTheme.textLight;
      default:
        return AppTheme.textLight;
    }
  }
}

class HealthRisk {
  final String type;
  final double riskLevel;
  final String trend;
  final DateTime lastUpdated;

  HealthRisk({
    required this.type,
    required this.riskLevel,
    required this.trend,
    required this.lastUpdated,
  });
}
