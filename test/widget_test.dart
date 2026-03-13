import 'package:flutter_test/flutter_test.dart';

import 'package:duoqueue/app/app.dart';

void main() {
  testWidgets('DuoQueue app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DuoQueueApp());
    await tester.pumpAndSettle();

    expect(find.text('Hızlı Eşleş'), findsOneWidget);
    expect(find.text('Ana Sayfa'), findsWidgets);
  });
}
