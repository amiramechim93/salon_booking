// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salon_booking/main.dart';
import 'package:salon_booking/screens/booking_confirmation_screen.dart';
import 'package:salon_booking/screens/booking_screen.dart';
import 'package:salon_booking/widgets/service_card.dart';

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

  testWidgets('A selected service flows from Home to confirmation and back', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MyApp());

    await _tapListItem(tester, 'Haircut & Styling');
    await _tapListItem(tester, 'Book an appointment');
    expect(find.byType(BookingScreen), findsOneWidget);

    final haircutCard = find.widgetWithText(ServiceCard, 'Haircut & Styling');
    await tester.scrollUntilVisible(
      haircutCard,
      110,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.widget<ServiceCard>(haircutCard).isSelected, isTrue);

    await _tapListItem(tester, '10:30 AM');
    await _tapListItem(tester, 'Confirm Booking');
    expect(find.byType(BookingConfirmationScreen), findsNothing);
    expect(
      find.text('Please enter your details and select a service and time.'),
      findsOneWidget,
    );

    final nameField = find.widgetWithText(TextField, 'Full name');
    await tester.scrollUntilVisible(
      nameField,
      -110,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    final phoneField = find.widgetWithText(TextField, 'Phone number');
    await tester.enterText(nameField, '  Ada Okafor  ');
    await tester.enterText(phoneField, 'abc');
    await _tapListItem(tester, 'Confirm Booking');
    expect(find.byType(BookingConfirmationScreen), findsNothing);
    expect(
      find.text('Please enter a phone number with 7 to 15 digits.'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      phoneField,
      -110,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.enterText(phoneField, '+234 801 234 5678');
    await _tapListItem(tester, 'Confirm Booking');
    expect(find.byType(BookingConfirmationScreen), findsOneWidget);
    expect(find.text('Booking confirmed'), findsOneWidget);
    expect(find.text('Ada Okafor'), findsOneWidget);
    expect(find.text('+234 801 234 5678'), findsOneWidget);
    expect(find.text('Haircut & Styling'), findsOneWidget);
    expect(find.text('10:30 AM'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(BookingScreen), findsOneWidget);
    await _tapListItem(tester, 'Hair Colour', scrollDelta: -110);
    await _tapListItem(tester, '3:30 PM');
    await _tapListItem(tester, 'Confirm Booking');
    expect(find.text('Ada Okafor'), findsOneWidget);
    expect(find.text('Hair Colour'), findsOneWidget);
    expect(find.text('3:30 PM'), findsOneWidget);

    await _tapListItem(tester, 'Return to Home');
    expect(find.byType(BookingConfirmationScreen), findsNothing);
    expect(find.byType(BookingScreen), findsNothing);
    await tester.scrollUntilVisible(
      haircutCard,
      -110,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.widget<ServiceCard>(haircutCard).isSelected, isTrue);

    await _tapListItem(tester, 'Book an appointment');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(BookingScreen), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _tapListItem(
  WidgetTester tester,
  String text, {
  double scrollDelta = 110,
}) async {
  final item = find.text(text);
  await tester.scrollUntilVisible(
    item,
    scrollDelta,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
  await tester.tap(item);
  await tester.pumpAndSettle();
}
