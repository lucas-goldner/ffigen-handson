import 'package:material_ui/material_ui.dart';

import '../../widgets/battery_approach_page.dart';
import 'pigeon_battery.dart';

class PigeonPage extends StatelessWidget {
  const PigeonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final battery = PigeonBattery();
    return BatteryApproachPage(
      title: '2 · Pigeon',
      howItWorks:
          'Same transport as MethodChannel (a BasicMessageChannel per method, '
          'StandardMessageCodec), but the code on BOTH sides is generated from '
          'one Dart file. Typed, compile-time checked — still async, still '
          'serialized.',
      filesToEdit: const [
        'pigeons/battery_api.dart',
        'ios/Runner/PigeonBattery.swift',
        'ios/Runner/AppDelegate.swift',
        'lib/approaches/pigeon/pigeon_battery.dart',
      ],
      readBattery: battery.getBatteryLevel,
    );
  }
}
