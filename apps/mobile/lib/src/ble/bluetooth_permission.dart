import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

/// Outcome of asking the operating system for the Bluetooth permissions
/// that BLE scanning and connecting need.
enum BluetoothPermissionOutcome { granted, denied, notApplicable }

class BluetoothPermissionService {
  const BluetoothPermissionService();

  /// Asks Android for the permissions the app needs before the first BLE scan.
  /// On Android 12+ (API 31+) this is the "Nearby devices" pair
  /// (BLUETOOTH_SCAN + BLUETOOTH_CONNECT); on older Android BLE scanning
  /// requires ACCESS_FINE_LOCATION. Already-granted permissions return
  /// immediately without showing a system dialog.
  Future<BluetoothPermissionOutcome> request() async {
    if (!Platform.isAndroid) return BluetoothPermissionOutcome.notApplicable;
    final permissions = await _requiredPermissions();
    final statuses = await permissions.request();
    final blocked = statuses.values.where((status) => !status.isGranted);
    return blocked.isEmpty
        ? BluetoothPermissionOutcome.granted
        : BluetoothPermissionOutcome.denied;
  }

  Future<bool> openAppSettingsPage() => openAppSettings();

  Future<List<Permission>> _requiredPermissions() async {
    final sdkInt = await _androidSdkInt();
    if (sdkInt != null && sdkInt < 31) {
      return <Permission>[Permission.location];
    }
    return <Permission>[Permission.bluetoothScan, Permission.bluetoothConnect];
  }

  Future<int?> _androidSdkInt() async {
    try {
      return (await DeviceInfoPlugin().androidInfo).version.sdkInt;
    } catch (_) {
      return null;
    }
  }
}
