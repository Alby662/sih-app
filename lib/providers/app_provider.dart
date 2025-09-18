import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';
  int _userPoints = 0;
  List<String> _userBadges = [];

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;
  int get userPoints => _userPoints;
  List<String> get userBadges => _userBadges;
  String? get currentUser => _isLoggedIn ? _userName : 'Guest User';

  // Login/Logout
  void login({required String name, required String email}) {
    _isLoggedIn = true;
    _userName = name;
    _userEmail = email;
    _userPoints = 100; // Starting points
    _userBadges = ['New Citizen']; // Starting badge
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _userName = '';
    _userEmail = '';
    _userPoints = 0;
    _userBadges = [];
    notifyListeners();
  }

  // Points and Badges
  void addPoints(int points) {
    _userPoints += points;
    _checkForNewBadges();
    notifyListeners();
  }

  void _checkForNewBadges() {
    if (_userPoints >= 500 && !_userBadges.contains('Urban Guardian')) {
      _userBadges.add('Urban Guardian');
    }
    if (_userPoints >= 1000 && !_userBadges.contains('City Champion')) {
      _userBadges.add('City Champion');
    }
    if (_userPoints >= 2000 && !_userBadges.contains('Community Hero')) {
      _userBadges.add('Community Hero');
    }
  }

  // Demo data for issues
  List<Map<String, dynamic>> get demoIssues => [
    {
      'id': '1',
      'title': 'Broken Streetlight',
      'description': 'Streetlight near Park Avenue is not working',
      'status': 'In Progress',
      'location': 'Park Avenue, Downtown',
      'latitude': 28.6139,
      'longitude': 77.2090,
      'type': 'Infrastructure',
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'image': 'assets/images/streetlight.jpg',
      'votes': 15,
    },
    {
      'id': '2',
      'title': 'Pothole on Main Street',
      'description': 'Large pothole causing traffic issues',
      'status': 'Submitted',
      'location': 'Main Street, City Center',
      'latitude': 28.6304,
      'longitude': 77.2177,
      'type': 'Road',
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'image': 'assets/images/pothole.jpg',
      'votes': 23,
    },
    {
      'id': '3',
      'title': 'Garbage Not Collected',
      'description': 'Garbage bins overflowing in residential area',
      'status': 'Resolved',
      'location': 'Green Valley Colony',
      'latitude': 28.5355,
      'longitude': 77.3910,
      'type': 'Sanitation',
      'date': DateTime.now().subtract(const Duration(days: 5)),
      'image': 'assets/images/garbage.jpg',
      'votes': 8,
    },
    {
      'id': '4',
      'title': 'Traffic Signal Issue',
      'description': 'Traffic light stuck on red for extended periods',
      'status': 'In Progress',
      'location': 'India Gate Circle',
      'latitude': 28.6129,
      'longitude': 77.2295,
      'type': 'Traffic',
      'date': DateTime.now().subtract(const Duration(hours: 6)),
      'image': 'assets/images/traffic.jpg',
      'votes': 31,
    },
    {
      'id': '5',
      'title': 'Air Pollution',
      'description': 'High levels of air pollution in industrial area',
      'status': 'Submitted',
      'location': 'Industrial Area, Phase 1',
      'latitude': 28.4595,
      'longitude': 77.0266,
      'type': 'Environment',
      'date': DateTime.now().subtract(const Duration(days: 3)),
      'image': 'assets/images/pollution.jpg',
      'votes': 42,
    },
  ];
}
