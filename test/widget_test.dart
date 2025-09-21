import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myntra_clone/main.dart';

// Ensure that MyApp is defined in main.dart as follows:
// class MyApp extends StatelessWidget { ... }

void main() {
  testWidgets('Myntra Clone smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyntraApp());

    // Verify that our app starts with Myntra title
    expect(find.text('Myntra'), findsOneWidget);

    // Verify that we have category tabs
    expect(find.text('MEN'), findsOneWidget);
    expect(find.text('WOMEN'), findsOneWidget);

    // Verify that we have a search icon
    expect(find.byIcon(Icons.search), findsOneWidget);

    // Verify that we have navigation items
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
  });
}
