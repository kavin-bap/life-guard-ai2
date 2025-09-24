import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_button.dart';

class EmergencyScreen extends ConsumerStatefulWidget {
  const EmergencyScreen({super.key});

  @override
  ConsumerState<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends ConsumerState<EmergencyScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _shakeController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _shakeAnimation;
  
  bool _isEmergencyActive = false;
  int _countdown = 5;
  List<EmergencyContact> _emergencyContacts = [];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _loadEmergencyContacts();
  }

  void _setupAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _shakeAnimation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticIn,
    ));
  }

  void _loadEmergencyContacts() {
    // Simulate loading emergency contacts
    setState(() {
      _emergencyContacts = [
        EmergencyContact(
          name: 'Dr. Sarah Johnson',
          phone: '+1-555-0123',
          relation: 'Primary Care Doctor',
          isEmergency: true,
        ),
        EmergencyContact(
          name: 'John Smith',
          phone: '+1-555-0456',
          relation: 'Emergency Contact',
          isEmergency: true,
        ),
        EmergencyContact(
          name: 'Jane Doe',
          phone: '+1-555-0789',
          relation: 'Family Member',
          isEmergency: false,
        ),
      ];
    });
  }

  void _triggerEmergency() {
    setState(() {
      _isEmergencyActive = true;
      _countdown = 5;
    });

    _pulseController.repeat(reverse: true);
    _shakeController.forward();

    // Start countdown
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_isEmergencyActive && mounted) {
        setState(() {
          _countdown--;
        });
        
        if (_countdown > 0) {
          _startCountdown();
        } else {
          _executeEmergency();
        }
      }
    });
  }

  void _executeEmergency() {
    // Call emergency services
    _callEmergencyServices();
    
    // Notify emergency contacts
    for (final contact in _emergencyContacts.where((c) => c.isEmergency)) {
      _callContact(contact);
    }
    
    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emergency services and contacts have been notified'),
        backgroundColor: AppTheme.warningRed,
        duration: Duration(seconds: 5),
      ),
    );
  }

  void _cancelEmergency() {
    setState(() {
      _isEmergencyActive = false;
    });
    
    _pulseController.stop();
    _shakeController.reset();
  }

  void _callEmergencyServices() async {
    const phoneNumber = 'tel:911';
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    }
  }

  void _callContact(EmergencyContact contact) async {
    final phoneNumber = 'tel:${contact.phone}';
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isEmergencyActive ? AppTheme.warningRed : AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('Emergency Response'),
        backgroundColor: _isEmergencyActive ? AppTheme.warningRed : AppTheme.backgroundWhite,
        foregroundColor: _isEmergencyActive ? Colors.white : AppTheme.textDark,
      ),
      body: _isEmergencyActive ? _buildEmergencyActiveView() : _buildNormalView(),
    );
  }

  Widget _buildNormalView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emergency SOS Button
          Center(
            child: GestureDetector(
              onTap: _triggerEmergency,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: AppTheme.warningRed,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.warningRed.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.emergency,
                      size: 80,
                      color: Colors.white,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'SOS',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Hold to activate',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Quick Actions
          Text(
            'Quick Actions',
            style: AppTheme.heading2,
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  'Call 911',
                  Icons.phone,
                  AppTheme.warningRed,
                  _callEmergencyServices,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildQuickActionCard(
                  'Find Hospitals',
                  Icons.local_hospital,
                  AppTheme.primaryBlue,
                  () {
                    // TODO: Navigate to maps screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Finding nearby hospitals...'),
                        backgroundColor: AppTheme.primaryBlue,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Emergency Contacts
          Text(
            'Emergency Contacts',
            style: AppTheme.heading2,
          ),
          const SizedBox(height: 16),

          ..._emergencyContacts.map((contact) => _buildContactCard(contact)),

          const SizedBox(height: 24),

          // Add Contact Button
          CustomButton(
            text: 'Add Emergency Contact',
            onPressed: () {
              // TODO: Navigate to add contact screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Add contact functionality coming soon'),
                  backgroundColor: AppTheme.primaryBlue,
                ),
              );
            },
            backgroundColor: AppTheme.accentAqua,
            width: double.infinity,
          ),

          const SizedBox(height: 24),

          // Emergency Information
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.warningRed.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.warningRed.withOpacity(0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppTheme.warningRed,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Emergency Information',
                      style: AppTheme.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.warningRed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'In case of emergency, this app will automatically contact emergency services and your designated emergency contacts. Make sure your emergency contacts are up to date.',
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.warningRed,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyActiveView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Emergency Animation
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _pulseAnimation.value,
                child: AnimatedBuilder(
                  animation: _shakeAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(_shakeAnimation.value, 0),
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.emergency,
                              size: 80,
                              color: AppTheme.warningRed,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'EMERGENCY',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.warningRed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // Countdown
          Text(
            'Calling emergency services in',
            style: AppTheme.heading3.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '$_countdown',
            style: const TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 32),

          // Cancel Button
          CustomButton(
            text: 'Cancel Emergency',
            onPressed: _cancelEmergency,
            backgroundColor: Colors.white,
            textColor: AppTheme.warningRed,
            width: 200,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: AppTheme.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(EmergencyContact contact) {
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
              color: contact.isEmergency
                  ? AppTheme.warningRed.withOpacity(0.1)
                  : AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              contact.isEmergency ? Icons.emergency : Icons.person,
              color: contact.isEmergency ? AppTheme.warningRed : AppTheme.primaryBlue,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  contact.relation,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
                Text(
                  contact.phone,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _callContact(contact),
            icon: const Icon(
              Icons.phone,
              color: AppTheme.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}

class EmergencyContact {
  final String name;
  final String phone;
  final String relation;
  final bool isEmergency;

  EmergencyContact({
    required this.name,
    required this.phone,
    required this.relation,
    required this.isEmergency,
  });
}
