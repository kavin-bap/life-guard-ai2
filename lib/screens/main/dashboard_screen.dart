import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/feature_card.dart';
import '../../widgets/stats_card.dart';
import 'ai/ai_diagnosis_screen.dart';
import 'ai/predictive_alerts_screen.dart';
import 'ai/consultations_screen.dart';
import 'safety/emergency_screen.dart';
import 'safety/backup_screen.dart';
import 'safety/devices_screen.dart';
import 'safety/maps_screen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    
    return authState.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        return Scaffold(
          backgroundColor: AppTheme.backgroundWhite,
          appBar: AppBar(
            title: Text(
              'Welcome back, ${user.name.split(' ').first}',
              style: AppTheme.heading3,
            ),
            actions: [
              IconButton(
                onPressed: () {
                  // TODO: Navigate to profile/settings
                },
                icon: const Icon(Icons.person_outline),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Quick Stats
                Row(
                  children: [
                    Expanded(
                      child: StatsCard(
                        title: 'Heart Rate',
                        value: '72',
                        unit: 'BPM',
                        color: AppTheme.warningRed,
                        icon: Icons.favorite,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatsCard(
                        title: 'Steps',
                        value: '8,432',
                        unit: 'today',
                        color: AppTheme.successGreen,
                        icon: Icons.directions_walk,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatsCard(
                        title: 'Active Alerts',
                        value: '2',
                        unit: 'alerts',
                        color: AppTheme.primaryBlue,
                        icon: Icons.notifications,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Two Column Layout
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column - AI Features
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Features',
                            style: AppTheme.heading2,
                          ),
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'AI Diagnosis',
                            description: 'Get instant health insights and preliminary diagnosis',
                            icon: Icons.psychology,
                            color: AppTheme.primaryBlue,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const AIDiagnosisScreen(),
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'Predictive Alerts',
                            description: 'AI-powered health risk predictions and early warnings',
                            icon: Icons.trending_up,
                            color: AppTheme.accentAqua,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const PredictiveAlertsScreen(),
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'AI Consultations',
                            description: 'Virtual consultations with AI health assistant',
                            icon: Icons.chat_bubble_outline,
                            color: AppTheme.successGreen,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const ConsultationsScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    // Right Column - Safety Features
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Safety & Medical',
                            style: AppTheme.heading2,
                          ),
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'Emergency Response',
                            description: 'Quick access to emergency services and contacts',
                            icon: Icons.emergency,
                            color: AppTheme.warningRed,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const EmergencyScreen(),
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'Data Backup',
                            description: 'Secure backup and restore of your health data',
                            icon: Icons.backup,
                            color: AppTheme.primaryBlue,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const BackupScreen(),
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'Device Integration',
                            description: 'Connect and sync with your health devices',
                            icon: Icons.devices,
                            color: AppTheme.accentAqua,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const DevicesScreen(),
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          FeatureCard(
                            title: 'Maps & Location',
                            description: 'Find nearby hospitals and share your location',
                            icon: Icons.location_on,
                            color: AppTheme.successGreen,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const MapsScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Recent Activity
                Text(
                  'Recent Activity',
                  style: AppTheme.heading2,
                ),
                const SizedBox(height: 16),
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: AppTheme.cardDecoration,
                  child: Column(
                    children: [
                      _buildActivityItem(
                        'Heart rate alert triggered',
                        '2 minutes ago',
                        Icons.favorite,
                        AppTheme.warningRed,
                      ),
                      const Divider(),
                      _buildActivityItem(
                        'AI consultation completed',
                        '1 hour ago',
                        Icons.chat_bubble_outline,
                        AppTheme.successGreen,
                      ),
                      const Divider(),
                      _buildActivityItem(
                        'Data backup successful',
                        '3 hours ago',
                        Icons.backup,
                        AppTheme.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppTheme.primaryBlue,
            unselectedItemColor: AppTheme.textLight,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.psychology),
                label: 'AI',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.emergency),
                label: 'Emergency',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: AppTheme.warningRed,
              ),
              const SizedBox(height: 16),
              Text(
                'Something went wrong',
                style: AppTheme.heading2,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: AppTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(authNotifierProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem(
    String title,
    String time,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  time,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
