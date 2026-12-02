import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shared UI for all three approaches.
///
/// You do NOT need to edit this file. Each approach page just hands in a
/// [readBattery] function. It may be async (MethodChannel, Pigeon) or
/// sync (FFIgen) — the page measures how long one call takes either way.
class BatteryApproachPage extends StatefulWidget {
  const BatteryApproachPage({
    super.key,
    required this.title,
    required this.howItWorks,
    required this.filesToEdit,
    required this.readBattery,
  });

  final String title;

  /// One-line "under the hood" summary shown on the page.
  final String howItWorks;

  /// Where the STEP comments live, shown while the approach is unimplemented.
  final List<String> filesToEdit;

  /// Returns the battery level in percent (0–100), or -1 if unknown.
  final FutureOr<int> Function() readBattery;

  @override
  State<BatteryApproachPage> createState() => _BatteryApproachPageState();
}

class _BatteryApproachPageState extends State<BatteryApproachPage> {
  int? _level;
  Duration? _lastCall;
  double? _avgMicros;
  String? _error;
  bool _busy = false;

  Future<int> _callOnce() async {
    final result = widget.readBattery();
    return result is Future<int> ? await result : result;
  }

  Future<void> _read() async {
    setState(() => _busy = true);
    try {
      final sw = Stopwatch()..start();
      final level = await _callOnce();
      sw.stop();
      setState(() {
        _level = level;
        _lastCall = sw.elapsed;
        _error = null;
      });
    } catch (e) {
      setState(() => _error = _describe(e));
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _benchmark() async {
    const runs = 1000;
    setState(() => _busy = true);
    try {
      final sw = Stopwatch()..start();
      for (var i = 0; i < runs; i++) {
        await _callOnce();
      }
      sw.stop();
      setState(() {
        _avgMicros = sw.elapsedMicroseconds / runs;
        _error = null;
      });
    } catch (e) {
      setState(() => _error = _describe(e));
    } finally {
      setState(() => _busy = false);
    }
  }

  String _describe(Object e) {
    if (e is UnimplementedError) {
      return 'Not implemented yet 👀\n\n'
          'Open these files and follow the STEP comments:\n'
          '${widget.filesToEdit.map((f) => '• $f').join('\n')}';
    }
    if (e is MissingPluginException) {
      return 'MissingPluginException — Dart sent the message, but nobody on '
          'the iOS side is listening on that channel.\n'
          'Did you register the handler in AppDelegate.swift and do a full '
          'rebuild (not hot reload)?\n\n$e';
    }
    return e.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final level = _level;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(widget.howItWorks, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 32),
          Center(
            child: Text(
              level == null
                  ? '--'
                  : level < 0
                  ? 'Unknown'
                  : '$level%',
              style: theme.textTheme.displayLarge,
            ),
          ),
          if (level != null && level < 0)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'iOS returned -1. That is normal on the Simulator — '
                'run on a real iPhone to see a real value.',
                textAlign: TextAlign.center,
              ),
            ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _busy ? null : _read,
            icon: const Icon(Icons.battery_std),
            label: const Text('Read battery level'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _benchmark,
            icon: const Icon(Icons.speed),
            label: const Text('Benchmark: call it 1000×'),
          ),
          const SizedBox(height: 24),
          if (_lastCall != null)
            Text('Last call: ${_lastCall!.inMicroseconds} µs'),
          if (_avgMicros != null)
            Text(
              'Average over 1000 calls: ${_avgMicros!.toStringAsFixed(1)} µs',
            ),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(_error!),
            ),
          ],
        ],
      ),
    );
  }
}
