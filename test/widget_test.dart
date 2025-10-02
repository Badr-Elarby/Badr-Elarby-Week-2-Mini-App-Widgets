// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_app_widgits/main.dart';

void main() {
  testWidgets('Widget catalog loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WidgetCatalogApp());

    // Verify that the app bar title is present.
    expect(find.text('Widget Catalog'), findsOneWidget);

    // Verify that slider demo is present.
    expect(find.text('Slider Widget'), findsOneWidget);

    // Verify that animated cross fade demo is present.
    expect(find.text('AnimatedCrossFade Widget'), findsOneWidget);

    // Verify that rich text demo is present.
    expect(find.text('RichText Widget'), findsOneWidget);
  });
}
