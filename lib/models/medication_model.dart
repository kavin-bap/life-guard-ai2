import 'package:cloud_firestore/cloud_firestore.dart';

enum MedicationStatus {
  active,
  paused,
  completed,
  missed,
}

class MedicationModel {
  final String id;
  final String userId;
  final String name;
  final String dosage;
  final List<DateTime> schedule;
  final MedicationStatus status;
  final String? instructions;
  final DateTime createdAt;
  final DateTime? endDate;

  MedicationModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.dosage,
    required this.schedule,
    required this.status,
    this.instructions,
    required this.createdAt,
    this.endDate,
  });

  factory MedicationModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return MedicationModel(
      id: doc.id,
      userId: data['user_id'] ?? '',
      name: data['name'] ?? '',
      dosage: data['dosage'] ?? '',
      schedule: (data['schedule'] as List<dynamic>)
          .map((e) => (e as Timestamp).toDate())
          .toList(),
      status: MedicationStatus.values.firstWhere(
        (e) => e.toString() == 'MedicationStatus.${data['status']}',
        orElse: () => MedicationStatus.active,
      ),
      instructions: data['instructions'],
      createdAt: (data['created_at'] as Timestamp).toDate(),
      endDate: data['end_date'] != null
          ? (data['end_date'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'user_id': userId,
      'name': name,
      'dosage': dosage,
      'schedule': schedule.map((e) => Timestamp.fromDate(e)).toList(),
      'status': status.toString().split('.').last,
      'instructions': instructions,
      'created_at': Timestamp.fromDate(createdAt),
      'end_date': endDate != null ? Timestamp.fromDate(endDate!) : null,
    };
  }

  MedicationModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? dosage,
    List<DateTime>? schedule,
    MedicationStatus? status,
    String? instructions,
    DateTime? createdAt,
    DateTime? endDate,
  }) {
    return MedicationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      schedule: schedule ?? this.schedule,
      status: status ?? this.status,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
      endDate: endDate ?? this.endDate,
    );
  }
}
