
import 'package:flutter_test/flutter_test.dart';
import 'package:number_guessing_game/main.dart';

void main() {
  testWidgets('Number Guessing Game app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}
