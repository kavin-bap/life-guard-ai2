import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/consultation_model.dart';
import '../../widgets/custom_button.dart';

class ConsultationsScreen extends ConsumerStatefulWidget {
  const ConsultationsScreen({super.key});

  @override
  ConsumerState<ConsultationsScreen> createState() => _ConsultationsScreenState();
}

class _ConsultationsScreenState extends ConsumerState<ConsultationsScreen> {
  List<ConsultationModel> _consultations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadConsultations();
  }

  void _loadConsultations() {
    // Simulate loading consultations
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _consultations = [
          ConsultationModel(
            id: '1',
            userId: 'user1',
            diagnosis: 'Common cold with mild fever',
            recommendations: [
              'Rest and stay hydrated',
              'Use saline nasal spray',
              'Monitor temperature',
              'Consider over-the-counter cold medication'
            ],
            doctorReferral: 'Dr. Sarah Johnson - Internal Medicine',
            timestamp: DateTime.now().subtract(const Duration(hours: 2)),
            symptoms: {
              'fever': '101.2°F',
              'cough': 'mild',
              'congestion': 'moderate'
            },
            lifestyleAdvice: {
              'diet': 'Increase fluid intake, warm soups',
              'exercise': 'Light walking only',
              'sleep': '8-10 hours per night'
            },
          ),
          ConsultationModel(
            id: '2',
            userId: 'user1',
            diagnosis: 'Stress-related headaches',
            recommendations: [
              'Practice relaxation techniques',
              'Maintain regular sleep schedule',
              'Consider stress management therapy',
              'Monitor headache frequency'
            ],
            doctorReferral: 'Dr. Michael Chen - Neurology',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
            symptoms: {
              'headache': 'tension-type',
              'duration': '2-3 hours',
              'frequency': 'daily'
            },
            lifestyleAdvice: {
              'diet': 'Regular meals, avoid caffeine',
              'exercise': 'Yoga and meditation',
              'sleep': 'Consistent bedtime routine'
            },
          ),
          ConsultationModel(
            id: '3',
            userId: 'user1',
            diagnosis: 'Minor muscle strain',
            recommendations: [
              'Apply ice for 20 minutes',
              'Rest the affected area',
              'Gentle stretching exercises',
              'Over-the-counter pain relief if needed'
            ],
            doctorReferral: 'Dr. Emily Rodriguez - Sports Medicine',
            timestamp: DateTime.now().subtract(const Duration(days: 3)),
            symptoms: {
              'pain': 'moderate',
              'location': 'lower back',
              'movement': 'limited'
            },
            lifestyleAdvice: {
              'diet': 'Anti-inflammatory foods',
              'exercise': 'Gentle stretching, avoid heavy lifting',
              'sleep': 'Supportive mattress and pillow'
            },
          ),
        ];
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('AI Consultations'),
        backgroundColor: AppTheme.backgroundWhite,
        actions: [
          IconButton(
            onPressed: _startNewConsultation,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
              ),
            )
          : _consultations.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _consultations.length,
                  itemBuilder: (context, index) {
                    final consultation = _consultations[index];
                    return _buildConsultationCard(consultation);
                  },
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(60),
              ),
              child: const Icon(
                Icons.chat_bubble_outline,
                size: 60,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No Consultations Yet',
              style: AppTheme.heading2,
            ),
            const SizedBox(height: 12),
            Text(
              'Start your first AI consultation to get personalized health insights and recommendations.',
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.textLight,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Start Consultation',
              onPressed: _startNewConsultation,
              width: 200,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsultationCard(ConsultationModel consultation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.psychology,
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
                        'AI Consultation',
                        style: AppTheme.heading3,
                      ),
                      Text(
                        _formatDateTime(consultation.timestamp),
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
                    color: AppTheme.successGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Completed',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.successGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Diagnosis
                Text(
                  'Diagnosis',
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  consultation.diagnosis,
                  style: AppTheme.bodyMedium,
                ),

                const SizedBox(height: 16),

                // Recommendations
                Text(
                  'Recommendations',
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                ...consultation.recommendations.take(3).map((recommendation) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(top: 8, right: 12),
                        decoration: const BoxDecoration(
                          color: AppTheme.accentAqua,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          recommendation,
                          style: AppTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                )),

                if (consultation.recommendations.length > 3) ...[
                  const SizedBox(height: 8),
                  Text(
                    '+${consultation.recommendations.length - 3} more recommendations',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Doctor Referral
                if (consultation.doctorReferral != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.accentAqua.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.person_outline,
                          color: AppTheme.accentAqua,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Referred to: ${consultation.doctorReferral}',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.accentAqua,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'View Details',
                        onPressed: () => _viewConsultationDetails(consultation),
                        backgroundColor: AppTheme.backgroundWhite,
                        textColor: AppTheme.primaryBlue,
                        borderColor: AppTheme.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: 'Export',
                        onPressed: () => _exportConsultation(consultation),
                        backgroundColor: AppTheme.accentAqua,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _startNewConsultation() {
    // TODO: Navigate to new consultation flow
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Starting new consultation...'),
        backgroundColor: AppTheme.primaryBlue,
      ),
    );
  }

  void _viewConsultationDetails(ConsultationModel consultation) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildConsultationDetailsModal(consultation),
    );
  }

  Widget _buildConsultationDetailsModal(ConsultationModel consultation) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: AppTheme.backgroundWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: AppTheme.textLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  'Consultation Details',
                  style: AppTheme.heading2,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Diagnosis
                  _buildDetailSection(
                    'Diagnosis',
                    consultation.diagnosis,
                    Icons.medical_information,
                    AppTheme.primaryBlue,
                  ),
                  
                  // Symptoms
                  if (consultation.symptoms != null)
                    _buildDetailSection(
                      'Symptoms',
                      consultation.symptoms!.entries
                          .map((e) => '${e.key}: ${e.value}')
                          .join('\n'),
                      Icons.sick,
                      AppTheme.warningRed,
                    ),
                  
                  // Recommendations
                  _buildDetailSection(
                    'Recommendations',
                    consultation.recommendations.join('\n'),
                    Icons.lightbulb_outline,
                    AppTheme.accentAqua,
                  ),
                  
                  // Lifestyle Advice
                  if (consultation.lifestyleAdvice != null)
                    _buildDetailSection(
                      'Lifestyle Advice',
                      consultation.lifestyleAdvice!.entries
                          .map((e) => '${e.key}: ${e.value}')
                          .join('\n'),
                      Icons.fitness_center,
                      AppTheme.successGreen,
                    ),
                  
                  // Doctor Referral
                  if (consultation.doctorReferral != null)
                    _buildDetailSection(
                      'Doctor Referral',
                      consultation.doctorReferral!,
                      Icons.person_outline,
                      AppTheme.accentAqua,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, String content, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: AppTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  void _exportConsultation(ConsultationModel consultation) {
    // TODO: Implement PDF export
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Consultation exported successfully'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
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
