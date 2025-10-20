import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:dog_walking_app/main.dart';
import 'package:dog_walking_app/schedule_service.dart';

void main() {
  testWidgets('HomePage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ScheduleService(),
        child: const MyApp(),
      ),
    );

    expect(find.text('Reservar un Paseo'), findsOneWidget);
    expect(find.text('Horarios Disponibles:'), findsOneWidget);
  });

  testWidgets('Navigate to AdminPage', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ScheduleService(),
        child: const MyApp(),
      ),
    );

    // Tap the admin icon to navigate.
    await tester.tap(find.byIcon(Icons.admin_panel_settings));
    await tester.pumpAndSettle();

    // Verify that the AdminPage is now visible.
    expect(find.text('Gestionar Disponibilidad'), findsOneWidget);
    expect(find.text('Reservar un Paseo'), findsNothing);
  });
}
