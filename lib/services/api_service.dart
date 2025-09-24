import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.options.baseUrl = 'https://api.lifeguardai.com';
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    
    // Add interceptors for authentication and error handling
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Add authentication headers
        // options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      },
      onError: (error, handler) {
        // Handle API errors
        print('API Error: ${error.message}');
        handler.next(error);
      },
    ));
  }

  // AI Diagnosis API
  Future<Map<String, dynamic>> getAIDiagnosis({
    required String symptoms,
    required String duration,
    required int severity,
  }) async {
    try {
      final response = await _dio.post('/ai/diagnosis', data: {
        'symptoms': symptoms,
        'duration': duration,
        'severity': severity,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to get AI diagnosis: $e');
    }
  }

  // Predictive Alerts API
  Future<Map<String, dynamic>> getPredictiveAlerts({
    required String userId,
  }) async {
    try {
      final response = await _dio.get('/ai/predict', queryParameters: {
        'user_id': userId,
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to get predictive alerts: $e');
    }
  }

  // Emergency Services API
  Future<Map<String, dynamic>> triggerEmergency({
    required String userId,
    required double latitude,
    required double longitude,
    String? message,
  }) async {
    try {
      final response = await _dio.post('/emergency/trigger', data: {
        'user_id': userId,
        'latitude': latitude,
        'longitude': longitude,
        'message': message,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to trigger emergency: $e');
    }
  }

  // Location Services API
  Future<List<Map<String, dynamic>>> getNearbyHospitals({
    required double latitude,
    required double longitude,
    int radius = 10, // in miles
  }) async {
    try {
      final response = await _dio.get('/location/nearby-hospitals', queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'radius': radius,
      });
      return List<Map<String, dynamic>>.from(response.data);
    } catch (e) {
      throw Exception('Failed to get nearby hospitals: $e');
    }
  }

  // Location Sharing API
  Future<Map<String, dynamic>> shareLocation({
    required String userId,
    required double latitude,
    required double longitude,
    required List<String> contactIds,
  }) async {
    try {
      final response = await _dio.post('/location/share', data: {
        'user_id': userId,
        'latitude': latitude,
        'longitude': longitude,
        'contact_ids': contactIds,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to share location: $e');
    }
  }

  // Wearable Device APIs
  Future<Map<String, dynamic>> syncAppleHealth({
    required String userId,
    required Map<String, dynamic> healthData,
  }) async {
    try {
      final response = await _dio.post('/wearables/apple-health', data: {
        'user_id': userId,
        'health_data': healthData,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to sync Apple Health data: $e');
    }
  }

  Future<Map<String, dynamic>> syncGoogleFit({
    required String userId,
    required Map<String, dynamic> fitnessData,
  }) async {
    try {
      final response = await _dio.post('/wearables/google-fit', data: {
        'user_id': userId,
        'fitness_data': fitnessData,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to sync Google Fit data: $e');
    }
  }

  Future<Map<String, dynamic>> syncFitbit({
    required String userId,
    required Map<String, dynamic> activityData,
  }) async {
    try {
      final response = await _dio.post('/wearables/fitbit', data: {
        'user_id': userId,
        'activity_data': activityData,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to sync Fitbit data: $e');
    }
  }

  // Backup API
  Future<Map<String, dynamic>> createBackup({
    required String userId,
    required Map<String, dynamic> backupData,
  }) async {
    try {
      final response = await _dio.post('/backup', data: {
        'user_id': userId,
        'backup_data': backupData,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to create backup: $e');
    }
  }

  Future<Map<String, dynamic>> restoreBackup({
    required String userId,
    required String backupId,
  }) async {
    try {
      final response = await _dio.post('/restore', data: {
        'user_id': userId,
        'backup_id': backupId,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to restore backup: $e');
    }
  }

  // Health Data API
  Future<Map<String, dynamic>> updateHealthData({
    required String userId,
    required Map<String, dynamic> healthMetrics,
  }) async {
    try {
      final response = await _dio.put('/health/data', data: {
        'user_id': userId,
        'health_metrics': healthMetrics,
        'timestamp': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to update health data: $e');
    }
  }

  // Alerts API
  Future<List<Map<String, dynamic>>> getAlerts({
    required String userId,
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      final response = await _dio.get('/alerts', queryParameters: {
        'user_id': userId,
        'limit': limit,
        'offset': offset,
      });
      return List<Map<String, dynamic>>.from(response.data);
    } catch (e) {
      throw Exception('Failed to get alerts: $e');
    }
  }

  Future<Map<String, dynamic>> updateAlertStatus({
    required String alertId,
    required String status,
  }) async {
    try {
      final response = await _dio.put('/alerts/$alertId', data: {
        'status': status,
        'updated_at': DateTime.now().toIso8601String(),
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to update alert status: $e');
    }
  }
}

// Provider for API service
final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
