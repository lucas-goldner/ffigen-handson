// ============================================================================
// APPROACH 3 · FFIgen  (Dart side — and that's the ONLY side)
// ============================================================================
//
// Do this AFTER STEP 3.1–3.4 in tool/ffigen.dart generated
// lib/approaches/ffigen/uikit_bindings.g.dart.
//
// Notice what is missing compared to approach 1 & 2:
//   ✗ no Swift file        ✗ no AppDelegate change
//   ✗ no channel / codec   ✗ no Future — this call is SYNCHRONOUS
//
// Why is it safe to touch UIKit from Dart? Since Flutter 3.29 the Dart UI
// thread and the iOS main thread are merged by default, so this code is
// already running on the main thread where UIKit wants to be called.
//
// ---------------------------------------------------------------------------
// STEP 3.5 — Call UIKit from Dart
//   1. import 'uikit_bindings.g.dart';
//   2. final device = UIDevice.getCurrentDevice();   // [UIDevice currentDevice]
//   3. device.isBatteryMonitoringEnabled = true;     // setter → objc_msgSend
//   4. final level = device.batteryLevel;            // double 0.0–1.0 or -1.0
//   5. return level < 0 ? -1 : (level * 100).round();
//
// STEP 3.6 — Run it, then press "Benchmark" on all three pages and compare.
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In lib/approaches/ffigen/ffigen_battery.dart implement the synchronous
//   FfigenBattery.getBatteryLevel() using the FFIgen-generated UIDevice
//   bindings in 'uikit_bindings.g.dart': UIDevice.getCurrentDevice(), set
//   isBatteryMonitoringEnabled = true, read batteryLevel (a double 0-1, or
//   negative if unknown) and return it as an int percent or -1.
//   Keep the method synchronous (returns int, not Future<int>).
// ============================================================================

import 'uikit_bindings.g.dart';

class FfigenBattery {
  /// Battery level in percent (0–100), or -1 if unknown.
  ///
  /// Note the return type: `int`, not `Future<int>`.
  int getBatteryLevel() {
    // STEP 3.5 — every line below is one objc_msgSend. No Swift involved.
    final device = UIDevice.getCurrentDevice(); // [UIDevice currentDevice]
    device.isBatteryMonitoringEnabled =
        true; // [device setBatteryMonitoringEnabled:YES]
    final level = device.batteryLevel; // [device batteryLevel]
    return level < 0 ? -1 : (level * 100).round();
  }
}
