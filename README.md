# 🐣 ffigen-handson — Native access from Flutter, 3 ways

Hands-on for ピヨピヨ会: read the **iOS battery level** (`UIDevice.batteryLevel`) from Flutter using

| # | Approach | You write | Generated | Call style |
|---|----------|-----------|-----------|------------|
| 1 | **MethodChannel** | Dart + Swift + glue | nothing | async, serialized |
| 2 | **Pigeon** | API definition + Swift impl | Dart client + Swift protocol | async, serialized |
| 3 | **FFIgen** | a generator script + Dart | Dart bindings to UIKit | **sync**, direct C call |

Each approach has its own page in the app. Every page has a **Read** button and a **Benchmark (1000×)** button so you can compare them at the end.

## Requirements

- macOS + Xcode (FFIgen needs Xcode's libclang and the iOS SDK)
- Flutter **3.50+** (stable, Dart 3.14) — `flutter --version`
- An iPhone is nice to have: the **Simulator always returns `-1`** for the battery level. Everything still works, you'll just see "Unknown".

```sh
git clone https://github.com/lucas-goldner/ffigen-handson
cd ffigen-handson
flutter pub get
flutter run        # pick an iOS device / simulator
```

The app runs right away. Each page says "Not implemented yet" and tells you which files to open.

## How to do the hands-on

Every file you need to edit has a header with:

- **STEP x.y** — what to do, in order
- **🤖 PROMPT FOR YOUR AI** — copy & paste into Claude / Copilot / Cursor etc.
- **💡 Snippet** — if you'd rather type it yourself

Search the project for `STEP` to see everything.

### 1 · MethodChannel
| Step | File |
|------|------|
| 1.1–1.2 | `lib/approaches/method_channel/method_channel_battery.dart` |
| 1.3–1.4 | `ios/Runner/MethodChannelBattery.swift` |
| 1.5 | `ios/Runner/AppDelegate.swift` → full rebuild |

### 2 · Pigeon
| Step | File |
|------|------|
| 2.1 | `pigeons/battery_api.dart` |
| 2.2 | `dart run pigeon --input pigeons/battery_api.dart` |
| 2.3–2.4 | `ios/Runner/PigeonBattery.swift` + `AppDelegate.swift` → full rebuild |
| 2.5 | `lib/approaches/pigeon/pigeon_battery.dart` |

### 3 · FFIgen
| Step | File |
|------|------|
| 3.1–3.3 | `tool/ffigen.dart` |
| 3.4 | `dart run tool/ffigen.dart` |
| 3.5 | `lib/approaches/ffigen/ffigen_battery.dart` |
| 3.6 | Run, then benchmark all three pages 🏁 |

No Swift, no AppDelegate change for approach 3.

> All Swift files are already added to the Xcode Runner target (including the
> Pigeon output `BatteryApi.g.swift`), so you never have to drag files into Xcode.

## Stuck? Peek at the answer

```sh
git diff main origin/solution          # exactly what changes
git checkout solution                  # the finished app
```

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| `MissingPluginException` | The Swift handler isn't registered. Uncomment the line in `AppDelegate.swift` and **stop + `flutter run`** again (hot reload doesn't reload Swift). |
| Shows "Unknown" / `-1` | You're on the Simulator. Normal. Try a real device. |
| `dart run tool/ffigen.dart` can't find libclang / SDK | `sudo xcode-select -s /Applications/Xcode.app` and open Xcode once to accept the license. |
| Pigeon page still says "Not implemented" | Did you do STEP 2.5 on the Dart side? |

## What's going on under the hood (short version)

- **MethodChannel**: `invokeMethod('getBatteryLevel')` → `StandardMethodCodec` encodes name + args to bytes → engine hands bytes to the platform → Swift handler `switch`es on the string → result encoded → bytes back → `Future` completes. Strings and `Any?` everywhere: typos and type mismatches are runtime errors.
- **Pigeon**: same transport (one `BasicMessageChannel` per method, `StandardMessageCodec`), but both ends are generated from one Dart file. Typed and compile-time checked. Still async + serialized.
- **FFIgen**: parses `UIDevice.h` with libclang and generates Dart that calls the Objective-C runtime directly via `dart:ffi` (`objc_msgSend(receiver, selector)`, using `package:objective_c`). No message, no codec, no thread hop — since Flutter 3.29 the Dart UI thread *is* the iOS main thread, so a synchronous UIKit call is fine.
