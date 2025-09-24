# Lifeguard AI - AI-Powered Healthcare and Safety App

A comprehensive cross-platform mobile application built with Flutter that integrates real-time monitoring, AI consultations, predictive alerts, and emergency response features.

## 🎨 Design & Theme

### Color Palette
- **Primary Blue**: #1A4C8B (royal blue – trust/medical)
- **Accent Aqua**: #00C2A8 (aqua green – vitality/alerts)
- **Background**: #F9FAFB (soft white – clean UI)
- **Warning/Alert**: #FF4D4D
- **Success/Healthy**: #2ECC71
- **Text**: #1F2937

### Typography
- **Headings**: Montserrat Bold
- **Body**: Inter Regular

### Layout Style
- Two-column split UI design
- Card-based sections with rounded corners and soft shadows
- Material Design icons
- Minimalist, modern, professional healthcare style

## 🚀 Features

### AI Features (Left Column)
- **AI Diagnosis**: Instant health insights and preliminary diagnosis
- **Predictive Alerts**: AI-powered health risk predictions and early warnings
- **AI Consultations**: Virtual consultations with AI health assistant

### Safety & Medical Features (Right Column)
- **Emergency Response**: Quick access to emergency services and contacts
- **Data Backup**: Secure backup and restore of health data
- **Device Integration**: Connect and sync with health devices (Apple Watch, Fitbit, Google Fit)
- **Maps & Location**: Find nearby hospitals and share location

### Additional Features
- Real-time health monitoring
- Medication tracking with notifications
- Emergency contact management
- Voice assistant integration
- PDF report generation
- Cloud storage integration

## 🛠️ Technical Stack

### Frontend
- **Framework**: Flutter 3.0+
- **State Management**: Riverpod
- **UI Components**: Material Design 3
- **Charts**: FL Chart
- **Animations**: Lottie

### Backend & Services
- **Authentication**: Firebase Auth (Email, Google, Apple)
- **Database**: Cloud Firestore
- **Storage**: Firebase Storage
- **Push Notifications**: Firebase Cloud Messaging
- **Maps**: Google Maps Flutter
- **Health Data**: Health package for device integration

### External APIs
- AI Diagnosis API
- Emergency Services API
- Location Services API
- Wearable Device APIs (Apple Health, Google Fit, Fitbit)

## 📱 Screen Flow

1. **Splash Screen** → Logo, tagline, gradient background
2. **Authentication** → Login/Signup with social options
3. **Dashboard** → Two-column layout with quick stats
4. **AI Features** → Diagnosis, Alerts, Consultations
5. **Safety Features** → Emergency, Backup, Devices, Maps

## 🗄️ Database Schema

### Collections
- **users**: User profiles and settings
- **alerts**: Health alerts and notifications
- **consultations**: AI consultation history
- **medications**: Medication schedules and tracking
- **backups**: Data backup records

### Security
- Firebase Authentication + JWT for external APIs
- AES-256 encryption for sensitive data
- HIPAA/GDPR compliance ready
- Role-based access control

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / VS Code
- Firebase project setup

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/lifeguard-ai.git
   cd lifeguard-ai
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project
   - Enable Authentication, Firestore, and Storage
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories

4. **Update Firebase Configuration**
   - Update `lib/firebase_options.dart` with your Firebase project details

5. **Run the app**
   ```bash
   flutter run
   ```

### Firebase Configuration

1. **Authentication**
   - Enable Email/Password authentication
   - Enable Google Sign-In
   - Enable Apple Sign-In (iOS)

2. **Firestore Database**
   - Create collections: users, alerts, consultations, medications, backups
   - Set up security rules

3. **Storage**
   - Configure storage rules for file uploads

## 📦 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  flutter_riverpod: ^2.4.9
  google_fonts: ^6.1.0
  fl_chart: ^0.66.0
```

### Device Integration
```yaml
  health: ^10.0.0
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
```

### UI & Utilities
```yaml
  lottie: ^2.7.0
  shimmer: ^3.0.0
  pdf: ^3.10.7
  url_launcher: ^6.2.2
```

## 🏗️ Project Structure

```
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   ├── user_model.dart
│   ├── alert_model.dart
│   ├── consultation_model.dart
│   └── medication_model.dart
├── providers/
│   └── auth_provider.dart
├── services/
│   └── auth_service.dart
├── screens/
│   ├── splash_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── main/
│   │   └── dashboard_screen.dart
│   ├── ai/
│   │   ├── ai_diagnosis_screen.dart
│   │   ├── predictive_alerts_screen.dart
│   │   └── consultations_screen.dart
│   └── safety/
│       ├── emergency_screen.dart
│       ├── backup_screen.dart
│       ├── devices_screen.dart
│       └── maps_screen.dart
├── widgets/
│   ├── custom_button.dart
│   ├── custom_text_field.dart
│   ├── feature_card.dart
│   └── stats_card.dart
└── theme/
    └── app_theme.dart
```

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```
FIREBASE_API_KEY=your_api_key
FIREBASE_PROJECT_ID=your_project_id
GOOGLE_MAPS_API_KEY=your_maps_key
```

### Platform-Specific Setup

#### Android
- Add Google Maps API key to `android/app/src/main/AndroidManifest.xml`
- Configure permissions for location, camera, and health data

#### iOS
- Add Google Maps API key to `ios/Runner/AppDelegate.swift`
- Configure Info.plist for location and health permissions

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test/

# Run with coverage
flutter test --coverage
```

## 📱 Build & Deploy

### Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Build iOS app
flutter build ios --release
```

## 🔒 Security & Compliance

- **Data Encryption**: AES-256 encryption for sensitive data
- **Authentication**: Multi-factor authentication support
- **Privacy**: HIPAA/GDPR compliant data handling
- **Secure Storage**: Encrypted local storage for sensitive information

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support, email support@lifeguardai.com or join our Slack channel.

## 🗺️ Roadmap

- [ ] Voice assistant integration
- [ ] Advanced AI diagnostics
- [ ] Telemedicine features
- [ ] Wearable device sync
- [ ] Multi-language support
- [ ] Offline mode
- [ ] Advanced analytics dashboard

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Material Design for UI components
- Open source community for various packages

---

**Lifeguard AI** - Your AI-Powered Guardian for Health and Safety
