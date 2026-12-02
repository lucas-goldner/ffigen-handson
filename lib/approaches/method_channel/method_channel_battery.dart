// ============================================================================
// APPROACH 1 · MethodChannel  (Dart side)
// ============================================================================
//
// Goal: ask iOS for the battery level over a MethodChannel.
//
// Files you will touch for this approach:
//   1. lib/approaches/method_channel/method_channel_battery.dart   ← you are here
//   2. ios/Runner/MethodChannelBattery.swift
//   3. ios/Runner/AppDelegate.swift
//
// ---------------------------------------------------------------------------
// STEP 1.1 — Create the channel
//   Import 'package:flutter/services.dart' and create a MethodChannel.
//   The name is just a string. It MUST match the Swift side exactly.
//   Use: 'ffigen_handson/battery'
//
// STEP 1.2 — Call the native method
//   Replace the `throw` in getBatteryLevel() with
//   `_channel.invokeMethod<int>('getBatteryLevel')`.
//   invokeMethod returns `int?` — decide what to do with null (return -1).
//
// Then go to ios/Runner/MethodChannelBattery.swift for STEP 1.3.
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In lib/approaches/method_channel/method_channel_battery.dart, implement
//   MethodChannelBattery.getBatteryLevel() using a MethodChannel named
//   'ffigen_handson/battery' that invokes the method 'getBatteryLevel' and
//   returns an int (battery percent 0-100, or -1 if null). Keep the class
//   and method signature the same. Only edit this file.
//
// ---------------------------------------------------------------------------
// 💡 Snippet if you want to type it yourself:
//
//   static const _channel = MethodChannel('ffigen_handson/battery');
//
//   Future<int> getBatteryLevel() async {
//     final level = await _channel.invokeMethod<int>('getBatteryLevel');
//     return level ?? -1;
//   }
// ============================================================================

import 'package:flutter/services.dart';

class MethodChannelBattery {
  // STEP 1.1 — the name must match the Swift side exactly.
  static const _channel = MethodChannel('ffigen_handson/battery');

  /// Battery level in percent (0–100), or -1 if unknown.
  Future<int> getBatteryLevel() async {
    // STEP 1.2 — 'getBatteryLevel' is just a string. Typo = runtime error.
    final level = await _channel.invokeMethod<int>('getBatteryLevel');
    return level ?? -1;
  }
}
