// ============================================================================
// APPROACH 2 · Pigeon  (Dart side)
// ============================================================================
//
// Do this AFTER you generated the code (STEP 2.1 + 2.2 in
// pigeons/battery_api.dart) and implemented the Swift side (STEP 2.3 + 2.4).
//
// ---------------------------------------------------------------------------
// STEP 2.5 — Use the generated client
//   1. import 'battery_api.g.dart';
//   2. create the generated class:   final _api = BatteryApi();
//   3. return `_api.getBatteryLevel()` — it is already a typed Future<int>.
//
//   Compare with approach 1: no channel name, no method-name string,
//   no `int?` cast. If you rename the method in pigeons/battery_api.dart and
//   regenerate, both Dart AND Swift stop compiling until you fix them.
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In lib/approaches/pigeon/pigeon_battery.dart, implement
//   PigeonBattery.getBatteryLevel() by calling getBatteryLevel() on the
//   Pigeon-generated BatteryApi class from 'battery_api.g.dart'.
//   Keep the class and method signature the same.
//
// ---------------------------------------------------------------------------
// 💡 Snippet:
//
//   import 'battery_api.g.dart';
//
//   class PigeonBattery {
//     final _api = BatteryApi();
//     Future<int> getBatteryLevel() => _api.getBatteryLevel();
//   }
// ============================================================================

import 'battery_api.g.dart';

class PigeonBattery {
  // STEP 2.5 — generated, typed client. No channel names, no casts.
  final _api = BatteryApi();

  /// Battery level in percent (0–100), or -1 if unknown.
  Future<int> getBatteryLevel() => _api.getBatteryLevel();
}
