import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/signup_page.dart';

void main() {
  testWidgets(
    'Signup screen loads correctly',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SignUpPage(),
        ),
      );

      await tester.pumpAndSettle();
      
      expect(
        find.text("Make Your Account"),
        findsOneWidget,
      );

      expect(
        find.text("Sign Up"),
        findsOneWidget,
      );

      expect(
        find.text("Already have an account? Login"),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Validation works',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SignUpPage(),
        ),
      );

      await tester.tap(find.text("Sign Up"));

      await tester.pump();

      expect(
        find.text("Enter your full name"),
        findsOneWidget,
      );

      expect(
        find.text("Enter your email"),
        findsOneWidget,
      );

      expect(
        find.text("Enter password"),
        findsOneWidget,
      );
    },
  );
}