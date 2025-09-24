import 'package:cloud_firestore/cloud_firestore.dart';

enum AlertType {
  health,
  emergency,
  medication,
  fallDetection,
  movement,
  heartRate,
  bloodPressure,
}

enum AlertStatus {
  active,
  inactive,
  resolved,
  dismissed,
}

class AlertModel {
  final String id;
  final String userId;
  final AlertType type;
  final AlertStatus status;
  final String title;
  final String description;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;
  final String? actionRequired;

  AlertModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.status,
    required this.title,
    required this.description,
    required this.timestamp,
    this.metadata,
    this.actionRequired,
  });

  factory AlertModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return AlertModel(
      id: doc.id,
      userId: data['user_id'] ?? '',
      type: AlertType.values.firstWhere(
        (e) => e.toString() == 'AlertType.${data['type']}',
        orElse: () => AlertType.health,
      ),
      status: AlertStatus.values.firstWhere(
        (e) => e.toString() == 'AlertStatus.${data['status']}',
        orElse: () => AlertStatus.active,
      ),
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      metadata: data['metadata'],
      actionRequired: data['action_required'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'user_id': userId,
      'type': type.toString().split('.').last,
      'status': status.toString().split('.').last,
      'title': title,
      'description': description,
      'timestamp': Timestamp.fromDate(timestamp),
      'metadata': metadata,
      'action_required': actionRequired,
    };
  }

  AlertModel copyWith({
    String? id,
    String? userId,
    AlertType? type,
    AlertStatus? status,
    String? title,
    String? description,
    DateTime? timestamp,
    Map<String, dynamic>? metadata,
    String? actionRequired,
  }) {
    return AlertModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      status: status ?? this.status,
      title: title ?? this.title,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      metadata: metadata ?? this.metadata,
      actionRequired: actionRequired ?? this.actionRequired,
    );
  }
}
