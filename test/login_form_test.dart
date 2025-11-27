import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobileprogramming14/login_screen.dart';

void main() {
  testWidgets('Login form validation test', (WidgetTester tester) async {
    await tester.pumpWidget(const LoginScreen());

    final emailField = find.byKey(const Key('email_field'));
    final passwordField = find.byKey(const Key('password_field'));
    final submitButton = find.byKey(const Key('submit_button'));
    final formFinder = find.byType(Form);

    final FormState formState = tester.state<FormState>(formFinder);
    formState.validate();
    await tester.pump();
    expect(find.text('Email required'), findsOneWidget);
    expect(find.text('Password required'), findsOneWidget);

    await tester.enterText(emailField, 'invalidemail');
    await tester.enterText(passwordField, '12345');
    formState.validate();
    await tester.pump();

    expect(find.text('Invalid email format'), findsOneWidget);

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '12345');
    formState.validate();
    await tester.pump();

    final ElevatedButton button =
    tester.widget<ElevatedButton>(submitButton);
    expect(button.onPressed != null, true);
  });
}
