import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:untitled2/main.dart';

void main() {
  testWidgets('PremiumApp UI renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PremiumApp());
    await tester.pumpAndSettle(); // Wait for animations to finish

    // Verify that the title text 'Good Morning' is displayed.
    expect(find.text('Good Morning'), findsOneWidget);

    // Verify that the user's name is displayed.
    expect(find.text('Alex Johnson'), findsOneWidget);

    // Verify that the balance is initially visible.
    expect(find.text('\$12,450.00'), findsOneWidget);

    // Tap the visibility icon to hide the balance.
    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pumpAndSettle();

    // Verify that the balance is now hidden.
    expect(find.text('••••••••'), findsOneWidget);
    expect(find.text('\$12,450.00'), findsNothing);

    // Verify that action buttons exist.
    expect(find.text('Send'), findsOneWidget);
    expect(find.text('Receive'), findsOneWidget);

    // Verify that a transaction is displayed.
    expect(find.text('Apple Music'), findsOneWidget);
  });
}
