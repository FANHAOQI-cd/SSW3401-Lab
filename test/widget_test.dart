import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_flutter_gui/main.dart';

void main() {
  testWidgets(
    'The second flight opens its own ticket and back restores the list',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Book Tickets logo'), findsOneWidget);
      expect(find.text('Book Tickets'), findsOneWidget);
      await tester.tap(find.text('View all').first);
      await tester.pumpAndSettle();
      expect(find.text('All tickets'), findsOneWidget);
      await tester.tap(find.text('Dhaka'));
      await tester.pumpAndSettle();
      expect(find.text('ET 10045'), findsOneWidget);
      expect(find.text('Shanghai'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('All tickets'), findsOneWidget);
    },
  );

  testWidgets(
    'Hotel grid passes the chosen hotel to the collapsing detail screen',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Hotels'));
      await tester.tap(find.text('View all').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Global Will'));
      await tester.pumpAndSettle();
      expect(find.text('About this hotel'), findsOneWidget);
      expect(find.text('\$40 / night'), findsOneWidget);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -280));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('All hotels'), findsOneWidget);
    },
  );

  testWidgets('Search accepts city or airport and handles empty results', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('Departure')), 'dha');
    await tester.tap(find.text('Find tickets'));
    await tester.pumpAndSettle();
    expect(find.text('Shanghai'), findsOneWidget);
    expect(find.text('London'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hotels'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('Hotel or city')),
      'nowhere',
    );
    await tester.tap(find.text('Find hotels'));
    await tester.pumpAndSettle();
    expect(find.text('No matching hotels'), findsOneWidget);
  });

  testWidgets(
    'Tickets, Previous, Profile and Home are reachable from navigation',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Tickets'));
      await tester.pumpAndSettle();
      expect(find.text('Passport'), findsOneWidget);
      await tester.tap(find.text('Previous'));
      await tester.pumpAndSettle();
      expect(find.text('No previous tickets'), findsOneWidget);
      await tester.tap(find.byTooltip('Profile'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('page-content')),
          matching: find.text('Profile'),
        ),
        findsOneWidget,
      );
      await tester.tap(find.byTooltip('Home'));
      await tester.pumpAndSettle();
      expect(find.text('Good morning'), findsOneWidget);
    },
  );

  testWidgets('Home fits a narrow phone with enlarged text', (tester) async {
    tester.view.physicalSize = const Size(280, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Book Tickets'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
