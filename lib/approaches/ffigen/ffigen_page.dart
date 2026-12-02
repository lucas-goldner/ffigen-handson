import 'package:material_ui/material_ui.dart';

import '../../widgets/battery_approach_page.dart';
import 'ffigen_battery.dart';

class FfigenPage extends StatelessWidget {
  const FfigenPage({super.key});

  @override
  Widget build(BuildContext context) {
    final battery = FfigenBattery();
    return BatteryApproachPage(
      title: '3 · FFIgen',
      howItWorks:
          'FFIgen parsed UIDevice.h and generated Dart that calls '
          'objc_msgSend(UIDevice, @selector(batteryLevel)) through dart:ffi. '
          'No channel, no codec, no Swift — a direct, synchronous C call on '
          'the main thread.',
      filesToEdit: const [
        'tool/ffigen.dart',
        'lib/approaches/ffigen/ffigen_battery.dart',
      ],
      readBattery: battery.getBatteryLevel,
    );
  }
}
