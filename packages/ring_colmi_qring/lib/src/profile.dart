import 'package:ring_ble/ring_ble.dart';
import 'package:ring_core/ring_core.dart';

/// GATT profile for the COLMI/QRing family (R02, R03, R06, R09, R10, R12, ...).
///
/// All QRing-family rings share the same BLE services and 16-byte packet
/// framing. Device models differ only in their advertisement name and
/// firmware version prefix, which this profile uses for discovery matching.
/// Only rings that pair with the QRing app use this protocol.
abstract final class ColmiQringProfile {
  static const commandService = '6e40fff0-b5a3-f393-e0a9-e50e24dcca9e';
  static const commandWrite = '6e400002-b5a3-f393-e0a9-e50e24dcca9e';
  static const commandNotify = '6e400003-b5a3-f393-e0a9-e50e24dcca9e';
  static const bigDataService = 'de5bf728-d711-4e47-af26-65e3012a5dc7';
  static const bigDataNotify = 'de5bf729-d711-4e47-af26-65e3012a5dc7';
  static const bigDataWrite = 'de5bf72a-d711-4e47-af26-65e3012a5dc7';
  static const deviceInformationService =
      '0000180a-0000-1000-8000-00805f9b34fb';
  static const firmwareRevision = '00002a26-0000-1000-8000-00805f9b34fb';
  static const hardwareRevision = '00002a27-0000-1000-8000-00805f9b34fb';
  static const modelNumber = '00002a24-0000-1000-8000-00805f9b34fb';
  static const manufacturerName = '00002a29-0000-1000-8000-00805f9b34fb';

  // --- Advertisement name matching -------------------------------------

 static final _r12Name = RegExp(r'^(COLMI )?R(09|10|12)_.*$', caseSensitive: false);
  static final _r10Name = RegExp(
    r'^(COLMI\s+)?R10_.*$',
    caseSensitive: false,
  );
  static final _r09Name = RegExp(
    r'^(COLMI\s+)?R0?9_.*$',
    caseSensitive: false,
  );
  static final _qringFamilyName = RegExp(
    r'^(COLMI\s+)?R(02|03|06|07|09|10|11)_.*$',
    caseSensitive: false,
  );

  /// Matches a verified COLMI R12 advertisement.
  static bool isR12Advertisement(RingAdvertisement advertisement) =>
    _r12Name.hasMatch(advertisement.name.trim()) ||
    advertisement.serviceUuids
        .map((uuid) => uuid.toLowerCase())
        .contains(commandService);

  /// Matches a COLMI R10 advertisement (with or without the COLMI prefix).
  static bool isR10Advertisement(RingAdvertisement advertisement) =>
      _r10Name.hasMatch(advertisement.name.trim());

  /// Matches a COLMI R09 advertisement. Handles both `R09_XXXX` and `R9_XXXX`.
  static bool isR09Advertisement(RingAdvertisement advertisement) =>
      _r09Name.hasMatch(advertisement.name.trim());

  /// Matches any known QRing-family advertisement name.
  static bool isQringFamilyAdvertisement(RingAdvertisement advertisement) =>
      _qringFamilyName.hasMatch(advertisement.name.trim());

  /// The driver accepts R12, R10, and R09 advertisements by name.
  static bool isSupportedAdvertisement(RingAdvertisement advertisement) =>
      isR12Advertisement(advertisement) ||
      isR10Advertisement(advertisement) ||
      isR09Advertisement(advertisement);

  static bool isInclusiveCandidate(RingAdvertisement advertisement) =>
      isSupportedAdvertisement(advertisement) ||
      isQringFamilyAdvertisement(advertisement) ||
      advertisement.serviceUuids
          .map((uuid) => uuid.toLowerCase())
          .contains(commandService);

  // --- Firmware family detection ---------------------------------------

  /// Returns the hardware family prefix from a firmware string.
  ///
  /// Examples:
  ///   `RT11CR_1.00.09_260424` -> `RT11CR` (R12)
  ///   `RY03CR_1.00.06_241212` -> `RY03CR` (R10 / R02 / R06 family)
  static String? firmwareFamily(String? firmwareVersion) {
    if (firmwareVersion == null) return null;
    final underscore = firmwareVersion.indexOf('_');
    if (underscore <= 0) return null;
    return firmwareVersion.substring(0, underscore).toUpperCase();
  }

  /// Whether the firmware belongs to a known QRing-family hardware platform.
  static bool isKnownFirmwareFamily(String? firmwareVersion) {
    final family = firmwareFamily(firmwareVersion);
    if (family == null) return false;
    return _knownFirmwareFamilies.contains(family);
  }

  /// Known QRing-family firmware prefixes.
  ///
  /// RT11CR: COLMI R12 (Realtek RTL8762E family)
  /// RY03CR: COLMI R10 / R09 / R02 / R06 (Realtek RT02CR / RY03CR family)
  /// RT02CR: Earlier R02 / R09 hardware revision
  static const Set<String> _knownFirmwareFamilies = <String>{
    'RT11CR', // R12
    'RY03CR', // R10, R09, R02, R06
    'RT02CR', // R02, R09 (early hardware)
    'RT09', // R09
  };

  // --- Service validation ----------------------------------------------

  static ServiceValidation validateServices(Iterable<BleService> services) {
    BleService? command;
    BleService? bigData;
    for (final service in services) {
      switch (service.uuid.toLowerCase()) {
        case commandService:
          command = service;
          break;
        case bigDataService:
          bigData = service;
          break;
      }
    }
    final write = command?.characteristic(commandWrite);
    final notify = command?.characteristic(commandNotify);
    if (command == null ||
        write?.canWrite != true ||
        notify?.canNotify != true) {
      return const ServiceValidation.unsupported(
        'Expected QRing command service/characteristics were not present.',
      );
    }
    final bigWrite = bigData?.characteristic(bigDataWrite);
    final bigNotify = bigData?.characteristic(bigDataNotify);
    final supportsBigData =
        bigData != null &&
        bigWrite?.canWrite == true &&
        bigNotify?.canNotify == true;
    return ServiceValidation.supported(supportsBigData: supportsBigData);
  }

  static bool uuidMatches(String actual, String expected) {
    final left = _expandBluetoothUuid(actual);
    final right = _expandBluetoothUuid(expected);
    return left == right;
  }

  static String _expandBluetoothUuid(String value) {
    final normalised = value.trim().toLowerCase();
    if (normalised.length == 4) {
      return '0000$normalised-0000-1000-8000-00805f9b34fb';
    }
    if (normalised.length == 8) {
      return '$normalised-0000-1000-8000-00805f9b34fb';
    }
    return normalised;
  }
}

class ServiceValidation {
  const ServiceValidation.supported({required this.supportsBigData})
    : isSupported = true,
      reason = null;

  const ServiceValidation.unsupported(this.reason)
    : isSupported = false,
      supportsBigData = false;

  final bool isSupported;
  final bool supportsBigData;
  final String? reason;
}
