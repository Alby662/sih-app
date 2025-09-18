import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PermissionHelper {
  static Future<bool> requestCameraPermission(BuildContext context) async {
    // In a real implementation, this would use the permission_handler package
    // For now, we'll simulate permission handling with a dialog

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.camera_alt, color: AppTheme.primaryColor),
            SizedBox(width: 12),
            Text('Camera Permission'),
          ],
        ),
        content: const Text(
          'This app needs camera access to capture photos for documenting civic issues. Please allow camera permission to continue.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Deny'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: const Text('Allow', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  static Future<void> showPermissionDeniedDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: AppTheme.errorColor),
            SizedBox(width: 12),
            Text('Permission Required'),
          ],
        ),
        content: const Text(
          'Camera permission is required to capture photos for issue reporting. Please enable camera permission in your device settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // In a real implementation, this would open app settings
              _showSettingsInfo(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: const Text(
              'Open Settings',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  static void _showSettingsInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Please enable camera permission in Settings > Apps > Vixzcv > Permissions',
        ),
        duration: Duration(seconds: 4),
        backgroundColor: AppTheme.infoColor,
      ),
    );
  }
}
