// This is a basic Flutter widget test for AyurSutra app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:ayur_sutra_app/main.dart';

void main() {
  testWidgets('AyurSutra app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AyurSutraApp());

    // Verify that our app loads with the login screen
    expect(find.text('AYUR-SUTRA'), findsOneWidget);
    expect(find.text('Doctor'), findsOneWidget);
    expect(find.text('Patient'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);

    // Verify login form elements are present
    expect(find.text('Email or Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);

    // Test navigation to signup screen
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Verify signup screen loads
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });
}
