import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Quote generator displays initial quote', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Quote Generator'), findsOneWidget);
    expect(find.text('Stay hungry, stay foolish.'), findsOneWidget);
    expect(find.text('— Steve Jobs'), findsOneWidget);
    expect(find.text('New Quote'), findsOneWidget);
    expect(find.text('Quote 1 of 4'), findsOneWidget);
  });

  testWidgets('Tapping New Quote keeps app in valid state', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('New Quote'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    expect(find.textContaining(' of 4'), findsOneWidget);
    expect(find.text('Copy Quote'), findsOneWidget);
    expect(find.text('New Quote'), findsOneWidget);
  });
}
