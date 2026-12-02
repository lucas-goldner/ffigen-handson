// ============================================================================
// APPROACH 1 · MethodChannel  (iOS side)
// ============================================================================
//
// This file is already part of the Runner target — just edit it.
//
// ---------------------------------------------------------------------------
// STEP 1.3 — Listen on the channel
//   Inside register(with:):
//     a) get a registrar:  registry.registrar(forPlugin: "MethodChannelBattery")
//     b) create a FlutterMethodChannel with the SAME name as Dart
//        ('ffigen_handson/battery') and registrar.messenger()
//     c) setMethodCallHandler { call, result in ... }
//        - switch on call.method  (it's just a String! typos = runtime errors)
//        - "getBatteryLevel"  → result(batteryLevel())
//        - anything else      → result(FlutterMethodNotImplemented)
//
// STEP 1.4 — Read the battery
//   Implement batteryLevel():
//     UIDevice.current.isBatteryMonitoringEnabled = true
//     UIDevice.current.batteryLevel  is a Float 0.0–1.0 (or -1.0 if unknown)
//     return it as an Int percentage (keep -1 for unknown).
//
// STEP 1.5 — Wire it up
//   Open AppDelegate.swift and uncomment the STEP 1.5 line.
//   Then do a FULL rebuild (stop the app, `flutter run` again).
//   Hot reload does not reload Swift code.
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In ios/Runner/MethodChannelBattery.swift, implement
//   MethodChannelBattery.register(with:) so that it creates a
//   FlutterMethodChannel named "ffigen_handson/battery" using
//   registry.registrar(forPlugin: "MethodChannelBattery")!.messenger(),
//   and handles the method "getBatteryLevel" by returning
//   UIDevice.current.batteryLevel as an Int percent (enable battery
//   monitoring first; return -1 if the level is negative). Return
//   FlutterMethodNotImplemented for unknown methods. Then uncomment the
//   STEP 1.5 line in ios/Runner/AppDelegate.swift.
// ============================================================================

import Flutter
import UIKit

enum MethodChannelBattery {
  static func register(with registry: FlutterPluginRegistry) {
    // STEP 1.3
    guard let registrar = registry.registrar(forPlugin: "MethodChannelBattery") else { return }
    let channel = FlutterMethodChannel(
      name: "ffigen_handson/battery",
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "getBatteryLevel":
        result(batteryLevel())
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  // STEP 1.4
  static func batteryLevel() -> Int {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true
    let level = device.batteryLevel  // 0.0–1.0, -1.0 on the Simulator
    return level < 0 ? -1 : Int((level * 100).rounded())
  }
}
