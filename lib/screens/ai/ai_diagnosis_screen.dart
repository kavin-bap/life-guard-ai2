import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class AIDiagnosisScreen extends ConsumerStatefulWidget {
  const AIDiagnosisScreen({super.key});

  @override
  ConsumerState<AIDiagnosisScreen> createState() => _AIDiagnosisScreenState();
}

class _AIDiagnosisScreenState extends ConsumerState<AIDiagnosisScreen> {
  final _symptomsController = TextEditingController();
  final _durationController = TextEditingController();
  final _severityController = TextEditingController();
  bool _isAnalyzing = false;
  String? _diagnosis;
  List<String> _recommendations = [];

  @override
  void dispose() {
    _symptomsController.dispose();
    _durationController.dispose();
    _severityController.dispose();
    super.dispose();
  }

  Future<void> _analyzeSymptoms() async {
    if (_symptomsController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please describe your symptoms'),
          backgroundColor: AppTheme.warningRed,
        ),
      );
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _diagnosis = null;
      _recommendations = [];
    });

    // Simulate AI analysis
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isAnalyzing = false;
      _diagnosis = 'Based on your symptoms, this appears to be a common cold or mild respiratory infection.';
      _recommendations = [
        'Get plenty of rest and stay hydrated',
        'Use a humidifier to ease breathing',
        'Consider over-the-counter cold medication',
        'Monitor your temperature regularly',
        'Seek medical attention if symptoms worsen'
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('AI Diagnosis'),
        backgroundColor: AppTheme.backgroundWhite,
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
                              'AI Health Analysis',
                              style: AppTheme.heading2,
                            ),
                            Text(
                              'Describe your symptoms for AI-powered preliminary diagnosis',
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

            // Symptoms Input
            Text(
              'Describe Your Symptoms',
              style: AppTheme.heading3,
            ),
            const SizedBox(height: 16),

            CustomTextField(
              controller: _symptomsController,
              label: 'Symptoms',
              hintText: 'Describe your symptoms in detail...',
              maxLines: 4,
              prefixIcon: Icons.medical_services,
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _durationController,
                    label: 'Duration',
                    hintText: 'e.g., 2 days',
                    prefixIcon: Icons.schedule,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    controller: _severityController,
                    label: 'Severity (1-10)',
                    hintText: 'e.g., 6',
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.signal_cellular_alt,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Analyze Button
            CustomButton(
              text: _isAnalyzing ? 'Analyzing...' : 'Analyze Symptoms',
              onPressed: _isAnalyzing ? null : _analyzeSymptoms,
              isLoading: _isAnalyzing,
              width: double.infinity,
            ),

            if (_isAnalyzing) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'AI is analyzing your symptoms...',
                      style: AppTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],

            if (_diagnosis != null) ...[
              const SizedBox(height: 24),
              
              // Diagnosis Result
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.medical_information,
                          color: AppTheme.primaryBlue,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'AI Diagnosis',
                          style: AppTheme.heading3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _diagnosis!,
                      style: AppTheme.bodyLarge,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Recommendations
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          color: AppTheme.accentAqua,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Recommendations',
                          style: AppTheme.heading3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ..._recommendations.map((recommendation) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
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
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Export Report',
                      onPressed: () {
                        // TODO: Implement PDF export
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Report exported successfully'),
                            backgroundColor: AppTheme.successGreen,
                          ),
                        );
                      },
                      backgroundColor: AppTheme.accentAqua,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomButton(
                      text: 'Find Doctor',
                      onPressed: () {
                        // TODO: Navigate to doctor finder
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Finding nearby doctors...'),
                            backgroundColor: AppTheme.primaryBlue,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 24),

            // Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.warningRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.warningRed.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_outlined,
                    color: AppTheme.warningRed,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This is a preliminary AI diagnosis. Always consult with a healthcare professional for proper medical advice.',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.warningRed,
                      ),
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
