import 'package:material_ui/material_ui.dart';

import 'approaches/ffigen/ffigen_page.dart';
import 'approaches/method_channel/method_channel_page.dart';
import 'approaches/pigeon/pigeon_page.dart';

void main() {
  runApp(const HandsOnApp());
}

class HandsOnApp extends StatelessWidget {
  const HandsOnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Native Access Hands-on',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF5C518)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🐣 Native Access Hands-on')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Read the iOS battery level three different ways.\n'
              'Do them in order — each one fixes a pain point of the one before.',
            ),
          ),
          _ApproachTile(
            step: 1,
            title: 'MethodChannel',
            subtitle: 'Hand-written channel + string method names',
            page: MethodChannelPage(),
          ),
          _ApproachTile(
            step: 2,
            title: 'Pigeon',
            subtitle: 'Typed API, generated channel code',
            page: PigeonPage(),
          ),
          _ApproachTile(
            step: 3,
            title: 'FFIgen',
            subtitle: 'Call UIKit directly from Dart. No Swift.',
            page: FfigenPage(),
          ),
        ],
      ),
    );
  }
}

class _ApproachTile extends StatelessWidget {
  const _ApproachTile({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.page,
  });

  final int step;
  final String title;
  final String subtitle;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text('$step')),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () =>
            Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => page)),
      ),
    );
  }
}
