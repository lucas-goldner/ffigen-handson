// ============================================================================
// APPROACH 2 · Pigeon  (iOS side)
// ============================================================================
//
// After STEP 2.2, ios/Runner/BatteryApi.g.swift contains:
//   protocol BatteryApi { func getBatteryLevel() throws -> Int64 }
//   class BatteryApiSetup { static func setUp(binaryMessenger:api:) }
//
// Notice: no channel names, no `switch call.method`, no casting `Any?`.
// The compiler now tells you if Dart and Swift disagree.
//
// ---------------------------------------------------------------------------
// STEP 2.3 — Implement the generated protocol
//   Uncomment the class below. Xcode will complain until getBatteryLevel()
//   returns the battery percent as Int64 (same UIDevice code as approach 1).
//
// STEP 2.4 — Register it
//   Uncomment the body of register(with:) below, then uncomment the
//   STEP 2.4 line in AppDelegate.swift. Full rebuild.
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In ios/Runner/PigeonBattery.swift, implement the Pigeon-generated
//   `BatteryApi` protocol (see ios/Runner/BatteryApi.g.swift) in a class
//   PigeonBatteryApiImpl whose getBatteryLevel() returns
//   UIDevice.current.batteryLevel as an Int64 percent (enable battery
//   monitoring first; -1 if negative). In PigeonBattery.register(with:) call
//   BatteryApiSetup.setUp(binaryMessenger: registry.registrar(forPlugin:
//   "PigeonBattery")!.messenger(), api: PigeonBatteryApiImpl()). Then
//   uncomment the STEP 2.4 line in ios/Runner/AppDelegate.swift.
// ============================================================================

import Flutter
import UIKit

// STEP 2.3 — the compiler enforces this signature (it comes from Pigeon).
class PigeonBatteryApiImpl: BatteryApi {
  func getBatteryLevel() throws -> Int64 {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true
    let level = device.batteryLevel  // 0.0–1.0, -1.0 on the Simulator
    return level < 0 ? -1 : Int64((level * 100).rounded())
  }
}

enum PigeonBattery {
  static func register(with registry: FlutterPluginRegistry) {
    // STEP 2.4
    guard let registrar = registry.registrar(forPlugin: "PigeonBattery") else { return }
    BatteryApiSetup.setUp(binaryMessenger: registrar.messenger(), api: PigeonBatteryApiImpl())
  }
}
