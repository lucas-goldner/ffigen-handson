// ============================================================================
// APPROACH 3 · FFIgen  (the generator config)
// ============================================================================
//
// FFIgen reads Apple's own Objective-C header (UIDevice.h) with libclang and
// generates Dart that calls the Objective-C runtime (objc_msgSend) directly.
// No Swift. No channel. No codec. Needs a Mac with Xcode installed.
//
// (Since ffigen 19+ the config is a Dart script like this one.
//  The old ffigen.yaml format is deprecated.)
//
// ---------------------------------------------------------------------------
// STEP 3.1 — Point FFIgen at UIKit's UIDevice.h
//   entryPoints: the header file inside the iPhone SDK:
//     Uri.file('$iosSdkPath/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h')
//   (`iosSdkPath` comes from package:ffigen and asks xcrun for the SDK path.)
//
// STEP 3.2 — Tell FFIgen this is Objective-C
//   Uncomment `objectiveC: const ObjectiveC(),`
//
// STEP 3.3 — Only generate what you need
//   UIKit is HUGE. Add a Visitor that includes just the UIDevice interface:
//     Visitor(objCInterface: (node) {
//       if (node.name == 'UIDevice') node.isIncluded = true;
//     }),
//   (Optional) silence the enum-size warning for UIDeviceBatteryState:
//     enumClass: (node) => node.silenceWarning = true,
//
// STEP 3.4 — Generate
//     dart run tool/ffigen.dart
//   → lib/approaches/ffigen/uikit_bindings.g.dart
//   Open it: find `getCurrentDevice()`, `isBatteryMonitoringEnabled`,
//   `batteryLevel`. Each one is just objc_msgSend(receiver, selector).
//
// Then continue in lib/approaches/ffigen/ffigen_battery.dart (STEP 3.5).
//
// ---------------------------------------------------------------------------
// 🤖 PROMPT FOR YOUR AI (copy & paste):
//
//   Complete tool/ffigen.dart (package:ffigen 23, Dart config API, NOT yaml)
//   so it generates Objective-C bindings for only the UIDevice interface from
//   '$iosSdkPath/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h'
//   into lib/approaches/ffigen/uikit_bindings.g.dart. Use
//   objectiveC: const ObjectiveC(), a Visitor with objCInterface that sets
//   isIncluded for 'UIDevice', and keep the existing compilerOptions. Then
//   run `dart run tool/ffigen.dart`.
// ============================================================================

import 'dart:io';

import 'package:ffigen/ffigen.dart';

Future<void> main() async {
  final packageRoot = Platform.script.resolve('../');

  final generator = FfiGenerator(
    input: Input(
      entryPoints: [
        // STEP 3.1
        Uri.file(
          '$iosSdkPath/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h',
        ),
      ],
      // Parse the headers as iOS (not macOS) code.
      compilerOptions: [
        '-isysroot',
        iosSdkPath,
        '-target',
        'arm64-apple-ios13.0',
      ],
      appendCompilerOptions: true,
    ),

    // STEP 3.2
    objectiveC: const ObjectiveC(),
    visitors: [
      // STEP 3.3 — only UIDevice. Everything it references becomes a stub.
      Visitor(
        objCInterface: (node) {
          if (node.name == 'UIDevice') node.isIncluded = true;
        },
        enumClass: (node) => node.silenceWarning = true,
      ),
    ],

    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve(
          'lib/approaches/ffigen/uikit_bindings.g.dart',
        ),
      ),
    ),
  );

  await generator.generate();
}
