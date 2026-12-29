import 'package:flutter_test/flutter_test.dart';
import 'package:lubsa/main.dart';

void main() {
  testWidgets('LÜBSA app launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const LubsaApp());

    await tester.pumpAndSettle();

    expect(find.text('LÜBSA'), findsWidgets);
  });
}
