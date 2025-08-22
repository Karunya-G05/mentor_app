// import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart'; // Make sure this path matches your app

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TrainingTrainsMentorApp());

    // These lines can be removed unless you are using a counter in your app.
    // Since your app does not have a counter, they will fail.
    // Keep test only if you have the counter logic.

    // Example safe test (checks if "Login" text is shown):
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
