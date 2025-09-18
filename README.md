# SIH App - Citizen Connect

A comprehensive Flutter-based civic engagement platform that enables citizens to report community issues, track their resolution progress, and contribute to improving their local area.

## 🌟 Features

### 🌐 Multi-Language Support
- Support for 6 languages: English, Hindi, Tamil, Telugu, Bengali, and Gujarati
- Interactive language selection during onboarding
- Native script display for better accessibility

### 📸 Real Camera Integration
- Live camera preview with professional controls
- Photo capture for issue documentation
- Front/rear camera switching
- Flash toggle functionality
- No media upload dependency - direct camera access only

### 🗺️ Interactive Maps
- Real Google Maps integration with issue markers
- Location-based issue visualization
- Current location detection and navigation
- Filterable markers by issue type and status
- Detailed issue information on marker tap

### 📋 Comprehensive Report System
- **Report Dashboard**: Central hub for all reporting activities
- **Create Reports**: Multi-step form with photo capture and location
- **Track Progress**: Real-time status updates from submission to resolution
- **My Reports**: Personal report management and history

### 🎮 Gamification
- Points and badges for active civic participation
- Recognition system for community contributors
- Progress tracking and achievements

## 🛠️ Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: Provider
- **Maps**: Google Maps Flutter
- **Camera**: Camera plugin with real-time preview
- **Permissions**: Permission Handler
- **Location**: Geolocator
- **UI**: Material Design 3 with custom theming

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (planned)
- ✅ Web (planned)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.1.0)
- Android Studio / VS Code
- Android device or emulator

### Installation

1. Clone the repository:
```bash
git clone https://github.com/SnoozeScript/sih-app.git
cd sih-app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Google Maps API key:
   - Get an API key from Google Cloud Console
   - Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` in `android/app/src/main/AndroidManifest.xml`

4. Run the app:
```bash
flutter run
```

## 🏗️ Build for Release

### Debug Build
```bash
flutter run --debug
```

### Release APK
```bash
flutter build apk --release
```

### Release App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

## 📂 Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/                  # UI screens
│   ├── onboarding_screen.dart    # Multi-language onboarding
│   ├── home_screen.dart          # Dashboard and overview
│   ├── camera_screen.dart        # Real camera integration
│   ├── map_screen.dart           # Interactive maps
│   ├── report_dashboard_screen.dart
│   ├── create_report_screen.dart
│   └── my_reports_screen.dart
├── providers/                # State management
├── models/                   # Data models
├── theme/                    # App theming
└── utils/                    # Utilities and helpers
```

## 🎨 Design Features

- **Material Design 3** compliance
- **Responsive layouts** for different screen sizes
- **Custom color theming** with professional gradients
- **Smooth animations** and transitions
- **Accessibility support** with multi-language capabilities

## 🔐 Permissions

The app requires the following permissions:
- **Camera**: For capturing issue photos
- **Location**: For map functionality and issue location
- **Internet**: For map tiles and API communication

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Team

Developed for Smart India Hackathon (SIH) 2025

## 📞 Support

For support and questions, please open an issue in the GitHub repository.

---

**Made with ❤️ for Smart India Hackathon 2025**
