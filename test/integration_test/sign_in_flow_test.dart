import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:mobileprogramming14/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Sign-in flow test', (WidgetTester tester) async {
    // Start the app
    app.main();
    await tester.pumpAndSettle();

    final emailField = find.byKey(const Key('email_field'));
    final passwordField = find.byKey(const Key('password_field'));
    final submitButton = find.byKey(const Key('submit_button'));

    // Enter credentials
    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '12345');

    await tester.pumpAndSettle(); // rebuild widget tree

    // Tap login button
    await tester.tap(submitButton);
    await tester.pumpAndSettle(); // wait for navigation

    // Verify home screen loaded
    expect(find.text('Welcome Home!'), findsOneWidget);
  });
}
