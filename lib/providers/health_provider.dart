import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/alert_model.dart';
import '../models/consultation_model.dart';
import '../models/medication_model.dart';
import '../services/api_service.dart';

// Health data provider
final healthDataProvider = StateNotifierProvider<HealthDataNotifier, Map<String, dynamic>>((ref) {
  return HealthDataNotifier();
});

class HealthDataNotifier extends StateNotifier<Map<String, dynamic>> {
  HealthDataNotifier() : super({
    'heartRate': 72,
    'steps': 8432,
    'activeAlerts': 2,
    'lastUpdated': DateTime.now(),
  });

  void updateHeartRate(int heartRate) {
    state = {
      ...state,
      'heartRate': heartRate,
      'lastUpdated': DateTime.now(),
    };
  }

  void updateSteps(int steps) {
    state = {
      ...state,
      'steps': steps,
      'lastUpdated': DateTime.now(),
    };
  }

  void updateActiveAlerts(int count) {
    state = {
      ...state,
      'activeAlerts': count,
      'lastUpdated': DateTime.now(),
    };
  }
}

// Alerts provider
final alertsProvider = StreamProvider.family<List<AlertModel>, String>((ref, userId) {
  return FirebaseFirestore.instance
      .collection('alerts')
      .where('user_id', isEqualTo: userId)
      .orderBy('timestamp', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) => AlertModel.fromFirestore(doc)).toList();
  });
});

// Consultations provider
final consultationsProvider = StreamProvider.family<List<ConsultationModel>, String>((ref, userId) {
  return FirebaseFirestore.instance
      .collection('consultations')
      .where('user_id', isEqualTo: userId)
      .orderBy('timestamp', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) => ConsultationModel.fromFirestore(doc)).toList();
  });
});

// Medications provider
final medicationsProvider = StreamProvider.family<List<MedicationModel>, String>((ref, userId) {
  return FirebaseFirestore.instance
      .collection('medications')
      .where('user_id', isEqualTo: userId)
      .orderBy('created_at', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) => MedicationModel.fromFirestore(doc)).toList();
  });
});

// AI Diagnosis provider
final aiDiagnosisProvider = StateNotifierProvider<AIDiagnosisNotifier, AsyncValue<Map<String, dynamic>?>>((ref) {
  return AIDiagnosisNotifier(ref.read(apiServiceProvider));
});

class AIDiagnosisNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>?>> {
  final ApiService _apiService;

  AIDiagnosisNotifier(this._apiService) : super(const AsyncValue.data(null));

  Future<void> analyzeSymptoms({
    required String symptoms,
    required String duration,
    required int severity,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final result = await _apiService.getAIDiagnosis(
        symptoms: symptoms,
        duration: duration,
        severity: severity,
      );
      state = AsyncValue.data(result);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

// Predictive Alerts provider
final predictiveAlertsProvider = StateNotifierProvider<PredictiveAlertsNotifier, AsyncValue<Map<String, dynamic>?>>((ref) {
  return PredictiveAlertsNotifier(ref.read(apiServiceProvider));
});

class PredictiveAlertsNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>?>> {
  final ApiService _apiService;

  PredictiveAlertsNotifier(this._apiService) : super(const AsyncValue.data(null));

  Future<void> loadPredictiveAlerts(String userId) async {
    state = const AsyncValue.loading();
    
    try {
      final result = await _apiService.getPredictiveAlerts(userId: userId);
      state = AsyncValue.data(result);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

// Emergency provider
final emergencyProvider = StateNotifierProvider<EmergencyNotifier, EmergencyState>((ref) {
  return EmergencyNotifier(ref.read(apiServiceProvider));
});

class EmergencyNotifier extends StateNotifier<EmergencyState> {
  final ApiService _apiService;

  EmergencyNotifier(this._apiService) : super(EmergencyState.idle);

  Future<void> triggerEmergency({
    required String userId,
    required double latitude,
    required double longitude,
    String? message,
  }) async {
    state = EmergencyState.triggering;
    
    try {
      await _apiService.triggerEmergency(
        userId: userId,
        latitude: latitude,
        longitude: longitude,
        message: message,
      );
      state = EmergencyState.triggered;
    } catch (e) {
      state = EmergencyState.error;
    }
  }

  void reset() {
    state = EmergencyState.idle;
  }
}

enum EmergencyState {
  idle,
  triggering,
  triggered,
  error,
}

// Location provider
final locationProvider = StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier(ref.read(apiServiceProvider));
});

class LocationNotifier extends StateNotifier<LocationState> {
  final ApiService _apiService;

  LocationNotifier(this._apiService) : super(LocationState.initial);

  Future<void> loadNearbyHospitals({
    required double latitude,
    required double longitude,
  }) async {
    state = LocationState.loading;
    
    try {
      final hospitals = await _apiService.getNearbyHospitals(
        latitude: latitude,
        longitude: longitude,
      );
      state = LocationState.loaded(hospitals);
    } catch (e) {
      state = LocationState.error(e.toString());
    }
  }

  Future<void> shareLocation({
    required String userId,
    required double latitude,
    required double longitude,
    required List<String> contactIds,
  }) async {
    try {
      await _apiService.shareLocation(
        userId: userId,
        latitude: latitude,
        longitude: longitude,
        contactIds: contactIds,
      );
    } catch (e) {
      // Handle error
    }
  }
}

abstract class LocationState {
  const LocationState();
}

class LocationInitial extends LocationState {
  const LocationInitial();
}

class LocationLoading extends LocationState {
  const LocationLoading();
}

class LocationLoaded extends LocationState {
  final List<Map<String, dynamic>> hospitals;
  const LocationLoaded(this.hospitals);
}

class LocationError extends LocationState {
  final String message;
  const LocationError(this.message);
}

// Device sync provider
final deviceSyncProvider = StateNotifierProvider<DeviceSyncNotifier, DeviceSyncState>((ref) {
  return DeviceSyncNotifier(ref.read(apiServiceProvider));
});

class DeviceSyncNotifier extends StateNotifier<DeviceSyncState> {
  final ApiService _apiService;

  DeviceSyncNotifier(this._apiService) : super(DeviceSyncState.idle);

  Future<void> syncAppleHealth({
    required String userId,
    required Map<String, dynamic> healthData,
  }) async {
    state = DeviceSyncState.syncing;
    
    try {
      await _apiService.syncAppleHealth(
        userId: userId,
        healthData: healthData,
      );
      state = DeviceSyncState.synced;
    } catch (e) {
      state = DeviceSyncState.error(e.toString());
    }
  }

  Future<void> syncGoogleFit({
    required String userId,
    required Map<String, dynamic> fitnessData,
  }) async {
    state = DeviceSyncState.syncing;
    
    try {
      await _apiService.syncGoogleFit(
        userId: userId,
        fitnessData: fitnessData,
      );
      state = DeviceSyncState.synced;
    } catch (e) {
      state = DeviceSyncState.error(e.toString());
    }
  }

  Future<void> syncFitbit({
    required String userId,
    required Map<String, dynamic> activityData,
  }) async {
    state = DeviceSyncState.syncing;
    
    try {
      await _apiService.syncFitbit(
        userId: userId,
        activityData: activityData,
      );
      state = DeviceSyncState.synced;
    } catch (e) {
      state = DeviceSyncState.error(e.toString());
    }
  }

  void reset() {
    state = DeviceSyncState.idle;
  }
}

enum DeviceSyncState {
  idle,
  syncing,
  synced,
  error,
}

// Backup provider
final backupProvider = StateNotifierProvider<BackupNotifier, BackupState>((ref) {
  return BackupNotifier(ref.read(apiServiceProvider));
});

class BackupNotifier extends StateNotifier<BackupState> {
  final ApiService _apiService;

  BackupNotifier(this._apiService) : super(BackupState.idle);

  Future<void> createBackup({
    required String userId,
    required Map<String, dynamic> backupData,
  }) async {
    state = BackupState.creating;
    
    try {
      await _apiService.createBackup(
        userId: userId,
        backupData: backupData,
      );
      state = BackupState.created;
    } catch (e) {
      state = BackupState.error(e.toString());
    }
  }

  Future<void> restoreBackup({
    required String userId,
    required String backupId,
  }) async {
    state = BackupState.restoring;
    
    try {
      await _apiService.restoreBackup(
        userId: userId,
        backupId: backupId,
      );
      state = BackupState.restored;
    } catch (e) {
      state = BackupState.error(e.toString());
    }
  }

  void reset() {
    state = BackupState.idle;
  }
}

enum BackupState {
  idle,
  creating,
  created,
  restoring,
  restored,
  error,
}
