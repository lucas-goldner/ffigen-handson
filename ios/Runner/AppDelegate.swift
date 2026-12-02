import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // APPROACH 1 · STEP 1.5 — uncomment after implementing MethodChannelBattery.swift
    // MethodChannelBattery.register(with: engineBridge.pluginRegistry)

    // APPROACH 2 · STEP 2.4 — uncomment after implementing PigeonBattery.swift
    // PigeonBattery.register(with: engineBridge.pluginRegistry)

    // APPROACH 3 · nothing to do here. FFIgen needs no native registration. 🎉
  }
}
