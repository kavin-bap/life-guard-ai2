import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final EmergencyContact? emergencyContact;
  final String subscriptionPlan;
  final DateTime createdAt;
  final Map<String, dynamic>? healthData;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.emergencyContact,
    this.subscriptionPlan = 'free',
    required this.createdAt,
    this.healthData,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      emergencyContact: data['emergency_contact'] != null
          ? EmergencyContact.fromMap(data['emergency_contact'])
          : null,
      subscriptionPlan: data['subscription_plan'] ?? 'free',
      createdAt: (data['created_at'] as Timestamp).toDate(),
      healthData: data['health_data'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'emergency_contact': emergencyContact?.toMap(),
      'subscription_plan': subscriptionPlan,
      'created_at': Timestamp.fromDate(createdAt),
      'health_data': healthData,
    };
  }
}

class EmergencyContact {
  final String name;
  final String phone;
  final String relation;

  EmergencyContact({
    required this.name,
    required this.phone,
    required this.relation,
  });

  factory EmergencyContact.fromMap(Map<String, dynamic> map) {
    return EmergencyContact(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      relation: map['relation'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'relation': relation,
    };
  }
}
