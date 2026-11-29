// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salon_booking/main.dart';

void main() {
  testWidgets('Salon services can be browsed and selected on a phone', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(find.text('SalonBooking'), findsOneWidget);
    expect(find.text('Salon services'), findsOneWidget);
    final haircut = find.text('Haircut & Styling');
    await tester.scrollUntilVisible(haircut, 110);
    await tester.pumpAndSettle();
    expect(find.text('₦8000'), findsOneWidget);
    expect(find.text('45 min'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);

    await tester.tap(haircut);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    final hairColour = find.text('Hair Colour');
    await tester.scrollUntilVisible(hairColour, 110);
    await tester.pumpAndSettle();
    await tester.tap(hairColour);
    await tester.pumpAndSettle();

    final colourCard = find.ancestor(
      of: hairColour,
      matching: find.byType(InkWell),
    );
    expect(
      find.descendant(
        of: colourCard,
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(haircut, -110);
    await tester.pumpAndSettle();
    final haircutCard = find.ancestor(
      of: haircut,
      matching: find.byType(InkWell),
    );
    expect(
      find.descendant(
        of: haircutCard,
        matching: find.byIcon(Icons.circle_outlined),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
