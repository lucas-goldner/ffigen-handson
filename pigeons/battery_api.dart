// ============================================================================
// APPROACH 2 · Pigeon  (the API definition — the "contract")
// ============================================================================
//
// Pigeon reads THIS file and generates both sides of the channel for you:
//   → lib/approaches/pigeon/battery_api.g.dart   (Dart client)
//   → ios/Runner/BatteryApi.g.swift              (Swift protocol + setup)
//
// ---------------------------------------------------------------------------
// STEP 2.1 — Describe the API
//   Add ONE method to BatteryApi below:   int getBatteryLevel();
//   - @HostApi() means "implemented on the host (iOS), called from Dart".
//   - Write it synchronous here — Pigeon makes the Dart side a Future for you.
//   - (Bonus) Mark it @async if the native side needs a completion handler.
//
// STEP 2.2 — Generate the code
//   From the project root run:
//
//     dart run pigeon --input pigeons/battery_api.dart
//
//   Open the two generated files and look around. That is the
//   MethodChannel boilerplate you no longer write by hand.
//
// Then continue in ios/Runner/PigeonBattery.swift (STEP 2.3).
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   In pigeons/battery_api.dart add a method `int getBatteryLevel();` to the
//   @HostApi BatteryApi class. Do not change the ConfigurePigeon paths. Then
//   run `dart run pigeon --input pigeons/battery_api.dart`.
// ============================================================================

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/approaches/pigeon/battery_api.g.dart',
    swiftOut: 'ios/Runner/BatteryApi.g.swift',
  ),
)
@HostApi()
abstract class BatteryApi {
  // STEP 2.1 — add:  int getBatteryLevel();
}
