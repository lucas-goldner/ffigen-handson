import 'package:material_ui/material_ui.dart';

import '../../widgets/battery_approach_page.dart';
import 'method_channel_battery.dart';

class MethodChannelPage extends StatelessWidget {
  const MethodChannelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final battery = MethodChannelBattery();
    return BatteryApproachPage(
      title: '1 · MethodChannel',
      howItWorks:
          'Dart encodes ("getBatteryLevel", args) with StandardMethodCodec → '
          'bytes cross the engine → Swift decodes, switches on the method '
          'name, answers → bytes come back → Future completes. Always async.',
      filesToEdit: const [
        'lib/approaches/method_channel/method_channel_battery.dart',
        'ios/Runner/MethodChannelBattery.swift',
        'ios/Runner/AppDelegate.swift',
      ],
      readBattery: battery.getBatteryLevel,
    );
  }
}
