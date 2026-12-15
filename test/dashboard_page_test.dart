import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hotel_reservation_app/dashboard_page.dart';

class TestNavigatorObserver extends NavigatorObserver {
  bool pushed = false;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    pushed = true;
  }
}
void main() {
  group('Dashboard Page Tests', () {

    testWidgets(
      'Dashboard page loads successfully',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(DashboardPage),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Hotel title exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Hotel Reservation App'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Hotel banner image exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(Image),
          findsWidgets,
        );
      },
    );

    testWidgets(
      'AnimatedOpacity exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(AnimatedOpacity),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'AnimatedScale exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(AnimatedScale),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Room view options exist',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('City View'),
          findsOneWidget,
        );

        expect(
          find.text('Sea View'),
          findsOneWidget,
        );

        expect(
          find.text('No Preferences'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Checkboxes exist',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(CheckboxListTile),
          findsWidgets,
        );
      },
    );
    testWidgets(
  'AC1 - Date picker appears for check-in date',
  (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(),
      ),
    );

    await tester.tap(find.text('Select Check-in Date'));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);
  },
);

// AC2
testWidgets(
  'AC2 - Check-out date cannot be earlier than check-in date',
  (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(),
      ),
    );

    await tester.tap(find.text('Select Check-in Date'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Select Check-out Date'));
    await tester.pumpAndSettle();

    final calendar =
        tester.widget<CalendarDatePicker>(
          find.byType(CalendarDatePicker),
        );

    expect(
      calendar.firstDate.isAfter(
        DateUtils.dateOnly(DateTime.now()).subtract(
          const Duration(days: 1),
        ),
      ),
      true,
    );
  },
);

// AC3
testWidgets(
  'AC3 - Guest numbers update within allowed range',
  (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(),
      ),
    );

    final sliders = find.byType(Slider);

    await tester.drag(sliders.at(0), const Offset(150, 0));
    await tester.pumpAndSettle();

    await tester.drag(sliders.at(1), const Offset(150, 0));
    await tester.pumpAndSettle();

    final adultsSlider =
        tester.widget<Slider>(sliders.at(0));

    final childrenSlider =
        tester.widget<Slider>(sliders.at(1));

    expect(adultsSlider.value, inInclusiveRange(1, 5));
    expect(childrenSlider.value, inInclusiveRange(0, 5));

    expect(find.textContaining('Adults:'), findsOneWidget);
    expect(find.textContaining('Children:'), findsOneWidget);
  },
);

// AC4
testWidgets(
  'AC4 - Reservation preferences update',
  (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(),
      ),
    );

    await tester.ensureVisible(find.text('Breakfast'));
    await tester.tap(find.text('Breakfast'));
    await tester.pumpAndSettle();

    final breakfastTile =
        tester.widget<CheckboxListTile>(
      find.ancestor(
        of: find.text('Breakfast'),
        matching: find.byType(CheckboxListTile),
      ),
    );

    expect(breakfastTile.value, true);

    await tester.ensureVisible(find.text('Sea View'));
    await tester.tap(find.text('Sea View'));
    await tester.pumpAndSettle();

    expect(find.text('Sea View'), findsOneWidget);
  },
);

// AC5
testWidgets(
  'AC5 - Next button opens room selection page',
  (WidgetTester tester) async {
    final observer = TestNavigatorObserver();

    await tester.pumpWidget(
      MaterialApp(
        home: const DashboardPage(),
        navigatorObservers: [observer],
      ),
    );
    await tester.ensureVisible(find.text('Next'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(observer.pushed, isTrue);
  },
);
  });
}