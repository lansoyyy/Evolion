import 'package:evolion/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('EVOLION home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const EvolionApp());
    await tester.pump();

    expect(find.text('OPTIMIZE TODAY.'), findsOneWidget);
    expect(find.text('GET EARLY ACCESS'), findsWidgets);
  });
}
