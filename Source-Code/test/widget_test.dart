import 'package:flutter_test/flutter_test.dart';
import 'package:zootrail/main.dart';

void main() {
  testWidgets('ZooTrail design system smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ZooTrailApp());
    expect(find.text('ZooTrail'), findsOneWidget);
    expect(find.textContaining('Demo data'), findsOneWidget);
  });
}
