import 'package:flutter_test/flutter_test.dart';
import 'package:tanglaw_task/main.dart';

void main() {
  testWidgets('TanglawTask smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TanglawTaskApp());
    expect(find.text('TanglawTask'), findsOneWidget);
  });
}
