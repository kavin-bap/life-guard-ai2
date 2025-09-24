import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_button.dart';

class MapsScreen extends ConsumerStatefulWidget {
  const MapsScreen({super.key});

  @override
  ConsumerState<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends ConsumerState<MapsScreen> {
  bool _isLocationEnabled = false;
  bool _isSharingLocation = false;
  List<Hospital> _nearbyHospitals = [];
  String _currentLocation = 'Current Location';

  @override
  void initState() {
    super.initState();
    _loadNearbyHospitals();
  }

  void _loadNearbyHospitals() {
    // Simulate loading nearby hospitals
    setState(() {
      _nearbyHospitals = [
        Hospital(
          id: '1',
          name: 'City General Hospital',
          address: '123 Main St, City, State 12345',
          distance: 0.8,
          rating: 4.5,
          phone: '+1-555-0100',
          isEmergency: true,
          latitude: 37.7749,
          longitude: -122.4194,
        ),
        Hospital(
          id: '2',
          name: 'Regional Medical Center',
          address: '456 Oak Ave, City, State 12345',
          distance: 1.2,
          rating: 4.2,
          phone: '+1-555-0101',
          isEmergency: true,
          latitude: 37.7849,
          longitude: -122.4094,
        ),
        Hospital(
          id: '3',
          name: 'Community Health Clinic',
          address: '789 Pine St, City, State 12345',
          distance: 2.1,
          rating: 4.0,
          phone: '+1-555-0102',
          isEmergency: false,
          latitude: 37.7649,
          longitude: -122.4294,
        ),
        Hospital(
          id: '4',
          name: 'Emergency Care Center',
          address: '321 Elm St, City, State 12345',
          distance: 3.5,
          rating: 4.7,
          phone: '+1-555-0103',
          isEmergency: true,
          latitude: 37.7549,
          longitude: -122.4394,
        ),
      ]);
    });
  }

  void _toggleLocationSharing() {
    setState(() {
      _isSharingLocation = !_isSharingLocation;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isSharingLocation
              ? 'Location sharing enabled'
              : 'Location sharing disabled',
        ),
        backgroundColor: _isSharingLocation ? AppTheme.successGreen : AppTheme.warningRed,
      ),
    );
  }

  void _callHospital(Hospital hospital) async {
    final phoneNumber = 'tel:${hospital.phone}';
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    }
  }

  void _getDirections(Hospital hospital) async {
    final url = 'https://maps.google.com/maps?daddr=${hospital.latitude},${hospital.longitude}';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: const Text('Maps & Location'),
        backgroundColor: AppTheme.backgroundWhite,
        actions: [
          IconButton(
            onPressed: _toggleLocationSharing,
            icon: Icon(
              _isSharingLocation ? Icons.location_on : Icons.location_off,
              color: _isSharingLocation ? AppTheme.successGreen : AppTheme.textLight,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Map Placeholder
          Container(
            height: 300,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.primaryBlue.withOpacity(0.3),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  size: 64,
                  color: AppTheme.primaryBlue,
                ),
                const SizedBox(height: 16),
                Text(
                  'Interactive Map',
                  style: AppTheme.heading3.copyWith(
                    color: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Google Maps integration would be here',
                  style: AppTheme.bodyMedium.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
                const SizedBox(height: 16),
                CustomButton(
                  text: 'Open in Maps',
                  onPressed: () {
                    // TODO: Open Google Maps
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Opening Google Maps...'),
                        backgroundColor: AppTheme.primaryBlue,
                      ),
                    );
                  },
                  backgroundColor: AppTheme.primaryBlue,
                  width: 150,
                ),
              ],
            ),
          ),

          // Location Status
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: AppTheme.cardDecoration,
            child: Row(
              children: [
                Icon(
                  _isLocationEnabled ? Icons.location_on : Icons.location_off,
                  color: _isLocationEnabled ? AppTheme.successGreen : AppTheme.warningRed,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Location Services',
                        style: AppTheme.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _isLocationEnabled
                            ? 'Location access enabled'
                            : 'Location access required',
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _isLocationEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isLocationEnabled = value;
                    });
                  },
                  activeColor: AppTheme.successGreen,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Nearby Hospitals
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        'Nearby Hospitals',
                        style: AppTheme.heading2,
                      ),
                      const Spacer(),
                      Text(
                        '${_nearbyHospitals.length} found',
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _nearbyHospitals.length,
                    itemBuilder: (context, index) {
                      final hospital = _nearbyHospitals[index];
                      return _buildHospitalCard(hospital);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Find nearby hospitals
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Finding nearby hospitals...'),
              backgroundColor: AppTheme.primaryBlue,
            ),
          );
        },
        backgroundColor: AppTheme.primaryBlue,
        icon: const Icon(Icons.local_hospital),
        label: const Text('Find Hospitals'),
      ),
    );
  }

  Widget _buildHospitalCard(Hospital hospital) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: hospital.isEmergency
                      ? AppTheme.warningRed.withOpacity(0.1)
                      : AppTheme.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  hospital.isEmergency ? Icons.emergency : Icons.local_hospital,
                  color: hospital.isEmergency ? AppTheme.warningRed : AppTheme.primaryBlue,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hospital.name,
                      style: AppTheme.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      hospital.address,
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        hospital.rating.toString(),
                        style: AppTheme.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${hospital.distance.toStringAsFixed(1)} mi',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.textLight,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Row(
            children: [
              if (hospital.isEmergency)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.warningRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Emergency',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.warningRed,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              const Spacer(),
              CustomButton(
                text: 'Call',
                onPressed: () => _callHospital(hospital),
                backgroundColor: AppTheme.successGreen,
                width: 60,
                height: 32,
              ),
              const SizedBox(width: 8),
              CustomButton(
                text: 'Directions',
                onPressed: () => _getDirections(hospital),
                backgroundColor: AppTheme.primaryBlue,
                width: 80,
                height: 32,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Hospital {
  final String id;
  final String name;
  final String address;
  final double distance;
  final double rating;
  final String phone;
  final bool isEmergency;
  final double latitude;
  final double longitude;

  Hospital({
    required this.id,
    required this.name,
    required this.address,
    required this.distance,
    required this.rating,
    required this.phone,
    required this.isEmergency,
    required this.latitude,
    required this.longitude,
  });
}
