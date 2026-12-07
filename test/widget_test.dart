import 'package:flutter_test/flutter_test.dart';
import 'package:sidds_kitchen/main.dart';

void main() {
  testWidgets('Welcome screen test', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      find.text("Sidd's Kitchen"),
      findsOneWidget,
    );
  });
}