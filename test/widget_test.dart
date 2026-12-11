import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zenvolt_flutter_app/main.dart';
import 'package:zenvolt_flutter_app/screens/bills_screen.dart';

void main() {
  testWidgets(
    'Splash -> Welcome -> Login -> Home and navigates across bottom nav',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const ZenVoltApp());

      // Starts on Splash Screen
      expect(find.text('Initializing ZenVolt...'), findsOneWidget);

      // Advance past the 3-second splash timer to Welcome Screen
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      expect(find.text('Take Control of\nYour Energy'), findsOneWidget);

      // Tap "I already have an account" to open Login Screen
      await tester.ensureVisible(find.text('I already have an account'));
      await tester.tap(find.text('I already have an account'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to ZenVolt'), findsOneWidget);

      await tester.enterText(
        find.byType(TextFormField).at(0),
        'aarav.sharma@email.com',
      );
      await tester.enterText(find.byType(TextFormField).at(1), 'password123');
      await tester.ensureVisible(find.text('Log In'));
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      // Home tab (index 0)
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text('Predicted Next Bill'), findsOneWidget);

      // Switch to Bills tab (index 1)
      await tester.tap(find.text('Bills'));
      await tester.pumpAndSettle();
      expect(find.text('Electricity Bills'), findsOneWidget);

      // Switch to Insights tab (index 2)
      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();
      expect(find.text('AI Bill Prediction'), findsOneWidget);

      // Switch to Assistant tab (index 3)
      await tester.tap(find.text('Assistant'));
      await tester.pumpAndSettle();
      expect(find.text('AI Energy Assistant'), findsOneWidget);

      // Switch to Profile tab (index 4)
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Profile & Settings'), findsOneWidget);
    },
  );

  testWidgets('Uploads a PDF bill and displays PDF attachment badge', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final samplePdf = PickedBillPdf(
      fileName: 'march_2026_kseb_bill.pdf',
      sizeBytes: 24576,
      bytes: Uint8List.fromList('%PDF-1.4 mock'.codeUnits),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BillsScreen(
          showBottomNav: false,
          onPickPdf: () async => samplePdf,
        ),
      ),
    );

    await tester.tap(find.text('Upload PDF'));
    await tester.pumpAndSettle();

    expect(find.text('Upload PDF Bill'), findsOneWidget);
    expect(find.text('march_2026_kseb_bill.pdf'), findsOneWidget);
    expect(find.text('March 2026'), findsWidgets);

    // Fill amount and units in the form dialog
    await tester.enterText(find.byType(TextFormField).at(2), '2480');
    await tester.enterText(find.byType(TextFormField).at(3), '312');

    await tester.tap(find.text('Add Bill').last);
    await tester.pumpAndSettle();

    expect(find.text('march_2026_kseb_bill.pdf'), findsOneWidget);
    expect(find.text('March 2026'), findsOneWidget);

    // Tap the PDF badge to view PDF info
    await tester.tap(find.text('march_2026_kseb_bill.pdf'));
    await tester.pumpAndSettle();
    expect(find.text('Attached PDF Bill'), findsOneWidget);
    expect(find.text('Verified PDF header'), findsOneWidget);
  });
}
