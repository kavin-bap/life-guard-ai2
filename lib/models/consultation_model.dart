import 'package:cloud_firestore/cloud_firestore.dart';

class ConsultationModel {
  final String id;
  final String userId;
  final String diagnosis;
  final List<String> recommendations;
  final String? doctorReferral;
  final DateTime timestamp;
  final Map<String, dynamic>? symptoms;
  final Map<String, dynamic>? lifestyleAdvice;
  final String? prescriptionUrl;

  ConsultationModel({
    required this.id,
    required this.userId,
    required this.diagnosis,
    required this.recommendations,
    this.doctorReferral,
    required this.timestamp,
    this.symptoms,
    this.lifestyleAdvice,
    this.prescriptionUrl,
  });

  factory ConsultationModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ConsultationModel(
      id: doc.id,
      userId: data['user_id'] ?? '',
      diagnosis: data['diagnosis'] ?? '',
      recommendations: List<String>.from(data['recommendations'] ?? []),
      doctorReferral: data['doctor_referral'],
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      symptoms: data['symptoms'],
      lifestyleAdvice: data['lifestyle_advice'],
      prescriptionUrl: data['prescription_url'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'user_id': userId,
      'diagnosis': diagnosis,
      'recommendations': recommendations,
      'doctor_referral': doctorReferral,
      'timestamp': Timestamp.fromDate(timestamp),
      'symptoms': symptoms,
      'lifestyle_advice': lifestyleAdvice,
      'prescription_url': prescriptionUrl,
    };
  }
}
