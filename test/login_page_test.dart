import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/login_page.dart';

void main() {
  testWidgets(
    'Login screen loads',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: LoginPage(),
        ),
      );

      expect(
        find.text("Welcome Back"),
        findsOneWidget,
      );

      expect(
        find.text("Login"),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Validation works',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: LoginPage(),
        ),
      );

      await tester.pumpAndSettle();
      
      await tester.tap(find.text("Login"));

      await tester.pump();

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