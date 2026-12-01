import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:number_guessing_game/main.dart';

void main() {
  testWidgets('Bunny Number Game starts', (WidgetTester tester) async {
    await tester.pumpWidget(const BunnyNumberGame());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}