import 'package:ffigen_handson/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home lists the three approaches', (tester) async {
    await tester.pumpWidget(const HandsOnApp());
    expect(find.text('MethodChannel'), findsOneWidget);
    expect(find.text('Pigeon'), findsOneWidget);
    expect(find.text('FFIgen'), findsOneWidget);
  });
}
